const gomb = document.getElementById("gomb");
const p = document.getElementById("p");
const id = document.getElementById("id");

gomb.addEventListener("click", async () => {
    console.log("clicke log")
    if (id.value != "user") {
        return;
    }
    const response = await fetch('/api/response', {
        method: 'POST',
        headers: { "Content-Type": "application/json" },   // ← ezt add hozzá
        body: JSON.stringify({ name: id.value })            // ← json → JSON, id → name
    });
    const data = await response.json();
    console.log(data.users)                                 // ← data.message → data.users
    p.innerHTML = data.users                                // ← innerText → innerHTML
        .map(u => u.nev + " (" + u.szerepkor + ")")
        .join("<br>");
});