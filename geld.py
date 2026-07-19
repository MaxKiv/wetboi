a = 1000
r = 1 + (0.03 / 12.0)
start = 16000

print(r)
print("maand - bedrag")
for n in range(0, 12 * 30):
    init = start * (r**n)
    sn = a * ((1 - (r ** (n + 1))) / (1 - r))
    print(f"{n / 12:.1f}  🏧  {init + sn:.0f}")
