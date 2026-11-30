import { DatabaseSync } from "node:sqlite";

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
        const db = new DatabaseSync('../database.sqlite');
        const users = db.prepare('SELECT * FROM felhasznalo').all();
        db.close();
        return users;
    }
}
