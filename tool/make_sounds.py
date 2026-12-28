"""Makes the customer app's sounds. They are computed here, so nobody else
holds rights to them.

    python3 tool/make_sounds.py
"""

import math
import random
import struct
import wave
from pathlib import Path

RATE = 22050
OUT = Path(__file__).parent.parent / 'apps/customer_app/sounds'


def tone(length, pitch, decay, harmonics=(1,), start=0.0, volume=1.0):
    """A struck note. The pitch may change over time."""
    samples = [0.0] * int(RATE * (start + length))
    phase = 0.0
    for i in range(int(RATE * length)):
        t = i / RATE
        phase += 2 * math.pi * (pitch(t) if callable(pitch) else pitch) / RATE
        loud = min(t / 0.004, 1) * math.exp(-t * decay)
        loud *= min((length - t) / 0.01, 1)
        samples[int(RATE * start) + i] = (
            volume
            * loud
            * sum(h * math.sin(phase * (n + 1)) for n, h in enumerate(harmonics))
        )
    return samples


def click(start, volume=1.0):
    """One tooth of a ratchet."""
    noise = random.Random(int(start * 1000))
    samples = [0.0] * int(RATE * (start + 0.03))
    for i in range(int(RATE * 0.03)):
        t = i / RATE
        samples[int(RATE * start) + i] = (
            volume
            * math.exp(-t * 220)
            * (noise.uniform(-1, 1) + math.sin(2 * math.pi * 2600 * t))
            / 2
        )
    return samples


def write(name, *parts, volume=0.5):
    length = max(map(len, parts))
    mixed = [sum(p[i] for p in parts if i < len(p)) for i in range(length)]
    peak = max(map(abs, mixed))
    with wave.open(str(OUT / f'{name}.wav'), 'wb') as file:
        file.setparams((1, 2, RATE, 0, 'NONE', 'none'))
        file.writeframes(
            b''.join(
                struct.pack('<h', int(s / peak * volume * 32767)) for s in mixed
            )
        )


BELL = (1, 0.35, 0.12)

# A ratchet, then two notes going up: a booking or an order was sent.
write(
    'sent',
    *(click(i * 0.05, 0.7) for i in range(4)),
    tone(0.35, 659, 9, BELL, 0.2, 0.6),
    tone(0.5, 988, 7, BELL, 0.32, 0.6),
)
# A short drop that bounces up.
write('like', tone(0.14, lambda t: 420 + 3600 * t, 18, (1, 0.2)), volume=0.4)
# A part put down on the bench.
write('added', click(0, 0.6), tone(0.16, 196, 26, (1, 0.5, 0.3), 0.01), volume=0.45)
# An engine that picks up, then the note of the gauge.
write(
    'gauge',
    tone(0.95, lambda t: 70 + 150 * t * t, 0.6, (1, 0.6, 0.45, 0.3, 0.2), 0, 0.3),
    tone(0.5, 784, 8, BELL, 0.95, 0.5),
)
