@Test
fun crudAndRestoreKeepTheListInSync() = runBlocking {
    // Database in-memory; @Before dan @After ada di file lengkap.
    dao.insert(Note(title = "Belajar Room", note = "Entity dan DAO"))
    dao.insert(Note(title = "Latihan CRUD", note = "Tambah, edit, hapus"))

    var notes = dao.getAll().first()
    assertEquals(2, notes.size)
    val savedCrud = notes.first()

    dao.update(notes.last().copy(title = "Belajar Room Database"))
    notes = dao.getAll().first()
    assertEquals("Belajar Room Database", notes.last().title)

    dao.delete(savedCrud)
    notes = dao.getAll().first()
    assertEquals(1, notes.size)

    dao.insert(savedCrud)
    notes = dao.getAll().first()
    assertEquals(2, notes.size)
    assertEquals(savedCrud.id, notes.first().id)
}
