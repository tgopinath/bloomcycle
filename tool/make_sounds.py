"""Generates BloomCycle's original reminder sounds (no samples, no third-party audio).
Run: python3 tool/make_sounds.py  -> assets/sounds/*.wav and android res/raw/bc_*.wav"""
import math, random, struct, wave, os
SR = 22050
random.seed(7)

def env(i, n, a=0.01, d=None):
    t = i / SR
    att = min(1.0, t / a) if a > 0 else 1.0
    dec = math.exp(-t / d) if d else 1.0
    fade = min(1.0, (n - i) / (SR * 0.05))
    return att * dec * fade

def tone(freq, dur, decay=0.6, partials=((1, 1.0),), amp=0.5):
    n = int(SR * dur)
    return [amp * env(i, n, 0.005, decay) * sum(a * math.sin(2 * math.pi * freq * m * i / SR) for m, a in partials) for i in range(n)]

def mix(base, add, at):
    start = int(at * SR)
    if len(base) < start + len(add):
        base.extend([0.0] * (start + len(add) - len(base)))
    for i, v in enumerate(add):
        base[start + i] += v
    return base

def noise(dur, lp=0.05, amp=0.3):
    n = int(SR * dur); out = []; y = 0.0
    for _ in range(n):
        y += lp * (random.uniform(-1, 1) - y); out.append(y * amp / max(lp, 0.02) * 0.15)
    return out

BELL = ((1, 1), (2.0, .4), (2.76, .25), (5.4, .1))
PIANO = ((1, 1), (2, .5), (3, .25), (4, .12))
def note(n): return 440 * 2 ** ((n - 69) / 12)

def gentle_bell():
    s = []; mix(s, tone(880, 2.6, 0.9, BELL, .35), 0); mix(s, tone(660, 2.2, 0.8, BELL, .25), 0.45); return s
def flower_chime():
    s = []
    for k, m in enumerate([84, 88, 91, 96]): mix(s, tone(note(m), 1.6, .5, BELL, .22), k * .16)
    return s
def morning_birds():
    s = []
    for k in range(7):
        n = int(SR * .09); f0 = random.uniform(2800, 3600)
        ch = [.25 * env(i, n, .005) * math.sin(2 * math.pi * (f0 + 1800 * math.sin(math.pi * i / n)) * i / SR) for i in range(n)]
        mix(s, ch, .12 * k + (.35 if k > 3 else 0))
    mix(s, [0.0] * int(SR * .4), len(s) / SR); return s
def soft_piano():
    s = []
    for k, m in enumerate([72, 76, 79, 84]): mix(s, tone(note(m), 2.0, .7, PIANO, .18), k * .28)
    return s
def water_drops():
    s = []
    for k in range(5):
        n = int(SR * .18); f0 = random.uniform(900, 1400)
        d = [.35 * env(i, n, .002, .05) * math.sin(2 * math.pi * (f0 + 800 * i / n) * i / SR) for i in range(n)]
        mix(s, d, k * .22 + random.uniform(0, .06))
    mix(s, [0.0] * int(SR * .3), len(s) / SR); return s
def rain():
    s = noise(3.0, .3, .5); n = len(s)
    s = [v * min(1, i / (SR * .5)) * min(1, (n - i) / (SR * .8)) for i, v in enumerate(s)]
    for _ in range(30):
        mix(s, tone(random.uniform(1500, 3000), .05, .01, ((1, 1),), .08), random.uniform(0, 2.8))
    return s[:n]
def ocean_waves():
    s = noise(4.0, .02, .9); n = len(s)
    return [v * (.25 + .75 * math.sin(math.pi * i / n) ** 2) * min(1, (n - i) / (SR * .5)) for i, v in enumerate(s)]
def bamboo_chime():
    s = []
    for k, f in enumerate([523, 698, 587, 784]):
        mix(s, tone(f, .7, .12, ((1, 1), (2.9, .5), (5.2, .2)), .3), k * .2)
    return s
def garden_breeze():
    s = noise(3.0, .015, .6); n = len(s)
    s = [v * math.sin(math.pi * i / n) for i, v in enumerate(s)]
    mix(s, tone(note(88), 1.5, .6, BELL, .12), .8); mix(s, tone(note(91), 1.4, .6, BELL, .1), 1.3); return s[:max(n, 0)] if len(s) <= n else s
def calm_melody():
    s = []; seq = [72, 74, 76, 79, 76, 81]
    for k, m in enumerate(seq): mix(s, tone(note(m), .9, .35, PIANO, .2), k * .3)
    return s
def standard_alert():
    s = []
    for k in range(2):
        mix(s, tone(988, .16, 1, ((1, 1),), .3), k * .45); mix(s, tone(1319, .2, 1, ((1, 1),), .3), k * .45 + .17)
    return s

SOUNDS = dict(gentle_bell=gentle_bell, flower_chime=flower_chime, morning_birds=morning_birds, soft_piano=soft_piano,
              water_drops=water_drops, rain=rain, ocean_waves=ocean_waves, bamboo_chime=bamboo_chime,
              garden_breeze=garden_breeze, calm_melody=calm_melody, standard_alert=standard_alert)

def write(path, s):
    peak = max(1e-6, max(abs(v) for v in s)); g = 0.8 / peak
    with wave.open(path, 'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR)
        w.writeframes(b''.join(struct.pack('<h', int(max(-1, min(1, v * g)) * 32767)) for v in s))

root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
raw = os.path.join(root, 'android/app/src/main/res/raw'); os.makedirs(raw, exist_ok=True)
ios = os.path.join(root, 'ios/Runner/Sounds'); os.makedirs(ios, exist_ok=True)
for name, fn in SOUNDS.items():
    s = fn()
    for p in (f'{root}/assets/sounds/{name}.wav', f'{raw}/bc_{name}.wav', f'{ios}/bc_{name}.wav'):
        write(p, s)
    print(name, round(len(s) / SR, 2), 's')
