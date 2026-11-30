class NotesViewModel(application: Application) : AndroidViewModel(application) {

    private val dao = AppDatabase.getInstance(application).noteDao()

    val notes: StateFlow<List<Note>> = dao.getAll()
        .stateIn(
            scope = viewModelScope,
            started = SharingStarted.WhileSubscribed(5_000),
            initialValue = emptyList()
        )

    fun addNote(title: String, note: String) {
        val text = title.trim()
        if (text.isEmpty()) return
        viewModelScope.launch {
            dao.insert(Note(title = text, note = note.trim()))
        }
    }

    fun updateNote(note: Note, newTitle: String, newNote: String) {
        val text = newTitle.trim()
        if (text.isEmpty()) return
        viewModelScope.launch {
            dao.update(note.copy(title = text, note = newNote.trim()))
        }
    }

    fun deleteNote(note: Note) {
        viewModelScope.launch { dao.delete(note) }
    }

    fun restoreNote(note: Note) {
        viewModelScope.launch { dao.insert(note) }
    }
}
