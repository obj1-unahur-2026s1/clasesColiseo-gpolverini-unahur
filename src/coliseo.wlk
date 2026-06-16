object coliseo {
    const grupos = []

    // Registrar grupos en el coliseo
    method registrarGrupo(grupo) { grupos.add(grupo) }

    // Organizar combate entre dos grupos
    method organizarCombate(grupo1, grupo2) { grupo1.pelear(grupo2) }

    // Organizar combate entre un grupo y un gladiador suelto
    method organizarCombateConGladiador(grupo, gladiador) {
        const campeonGrupo = grupo.campeon()
        campeonGrupo.pelear(gladiador)
    }

    // Curar a un gladiador individual (restaura vida a 100)
    method curar(gladiador) { gladiador.curar() }

    // Curar a todos los gladiadores de un grupo
    method curarGrupo(grupo) { grupo.curarTodos() }
}
