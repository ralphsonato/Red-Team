const botaoTema = document.getElementById("botao-tema");
const iconeTema = document.getElementById("icone-tema");
const html = document.documentElement;

function aplicarTemaSalvo() {
    const temaSalvo = localStorage.getItem("tema");
    if (temaSalvo === "dark") {
        html.classList.add("dark");
        iconeTema.textContent = "☀️";
    } else {
        html.classList.remove("dark");
        iconeTema.textContent = "🌙";
    }
}

botaoTema.addEventListener("click", () => {
    const estaEscuro = html.classList.toggle("dark");
    iconeTema.textContent = estaEscuro ? "☀️" : "🌙";
    localStorage.setItem("tema", estaEscuro ? "dark" : "light");
});

aplicarTemaSalvo();
