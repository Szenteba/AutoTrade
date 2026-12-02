import { DatabaseSync } from "node:sqlite";
import { fileURLToPath } from "node:url";
import path from "node:path";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const dbPath = path.join(__dirname, "../database.sqlite");


export const userRepository = {
    getUserById(id) {
        const db = new DatabaseSync('./database.sqlite');
        const user = db.prepare('SELECT * FROM felhasznalo WHERE id = ?').get(id);
        db.close();
        return user;
    },
    getUsersByName(name) {
        const db = new DatabaseSync('./database.sqlite');
        const users = db.prepare('SELECT * FROM felhasznalo WHERE nev LIKE ?').all('%' + name + '%');
        db.close();
        return users;
    },
    getAllUsers() {
        console.log("eljut repo");
        const db = new DatabaseSync(dbPath);
        const users = db.prepare('SELECT * FROM felhasznalo').all();
        db.close();
        console.log("vissza repo");
        return users;
    }
}
