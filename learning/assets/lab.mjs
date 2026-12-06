const alphabet = "0123456789ABCDEF";

const samples = {
  alternating: { base: 2, digits: "01".repeat(40) },
  champernowne: { base: 10, digits: Array.from({ length: 160 }, (_, i) => i + 1).join("") },
  sample_pi: { base: 10, digits: "14159265358979323846264338327950288419716939937510" },
};

export function blockProfile(input, base, length) {
  if (![2, 10, 16].includes(base) || ![1, 2, 3].includes(length)) {
    throw new RangeError("settings");
  }
  const allowed = alphabet.slice(0, base);
  const digits = input.replace(/\s/g, "").toUpperCase();
  if ([...digits].some((digit) => !allowed.includes(digit))) {
    throw new RangeError("digits");
  }
  const windows = digits.length - length + 1;
  if (windows < 1) {
    throw new RangeError("short");
  }
  const size = base ** length;
  const counts = new Uint32Array(size);
  for (let start = 0; start < windows; start += 1) {
    counts[Number.parseInt(digits.slice(start, start + length), base)] += 1;
  }
  return { counts, windows, digits: digits.length, target: 1 / size };
}

function runLab(form) {
  const preset = document.getElementById("preset");
  const base = document.getElementById("base");
  const length = document.getElementById("length");
  const digits = document.getElementById("digits");
  const notice = document.getElementById("notice");
  const table = document.getElementById("counts");
  const body = table.tBodies[0];
  const lang = document.documentElement.lang;
  const thai = lang === "th";
  const integer = new Intl.NumberFormat(lang);
  const percent = new Intl.NumberFormat(lang, { style: "percent", maximumFractionDigits: 5 });

  function calculate() {
    const radix = Number(base.value);
    const width = Number(length.value);
    let result;
    try {
      result = blockProfile(digits.value, radix, width);
    } catch (error) {
      if (!(error instanceof RangeError)) throw error;
      body.replaceChildren();
      table.hidden = true;
      if (error.message === "short") {
        notice.textContent = thai ? "ใส่เลขให้พอนับได้อย่างน้อยหนึ่งกลุ่ม" : "Enter enough digits for at least one complete block.";
      } else {
        const allowed = alphabet.slice(0, radix).split("").join(" ");
        notice.textContent = thai ? `ฐานนี้ใช้ได้เฉพาะ ${allowed}` : `This base allows only these digits: ${allowed}.`;
      }
      digits.setAttribute("aria-invalid", "true");
      return;
    }

    digits.removeAttribute("aria-invalid");
    const fragment = document.createDocumentFragment();
    const target = percent.format(result.target);
    for (const [index, hits] of result.counts.entries()) {
      const row = document.createElement("tr");
      const word = document.createElement("th");
      word.scope = "row";
      word.textContent = index.toString(radix).toUpperCase().padStart(width, "0");
      row.append(word);
      for (const value of [integer.format(hits), percent.format(hits / result.windows), target]) {
        row.insertCell().textContent = value;
      }
      fragment.append(row);
    }
    body.replaceChildren(fragment);
    const total = integer.format(result.digits);
    const windows = integer.format(result.windows);
    notice.textContent = thai
      ? `เลข ${total} หลัก เลื่อนกรอบนับได้ ${windows} ตำแหน่ง`
      : `${total} digits · ${windows} complete block starts`;
    table.hidden = false;
  }

  function applyPreset() {
    const sample = samples[preset.value];
    if (!sample) {
      digits.focus();
      return;
    }
    digits.value = sample.digits;
    base.value = sample.base;
    calculate();
  }

  digits.addEventListener("input", () => {
    preset.value = "custom";
    digits.removeAttribute("aria-invalid");
    notice.textContent = "";
    table.hidden = true;
  });
  base.addEventListener("change", () => {
    preset.value = "custom";
    calculate();
  });
  length.addEventListener("change", calculate);
  preset.addEventListener("change", applyPreset);
  form.addEventListener("submit", (event) => {
    event.preventDefault();
    calculate();
  });

  applyPreset();
  form.hidden = false;
}

if (typeof document !== "undefined") {
  const form = document.getElementById("lab-form");
  if (form) runLab(form);
}
