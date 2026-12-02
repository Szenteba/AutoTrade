const gomb = document.getElementById("gomb");
const p = document.getElementById("p");
const id = document.getElementById("id");

gomb.addEventListener("click", async () => {
    console.log("clicke log")
    if (id.value != "user") {
        alert("Hibás azonosító!");
        return;
    }
    const response = await fetch('http://100.76.200.72:8443/proxy/4000/api/response', {
        method: 'GET',
        headers: { "Content-Type": "application/json" }
    });
    const data = await response.json();
    console.log(data.users)                                 // ← data.message → data.users
    p.innerHTML = "ID: " + data.id + " Name: " + data.name;  // ← data.message → data.users
});