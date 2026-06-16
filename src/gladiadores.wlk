// Clase base para todos los gladiadores
class Gladiador {
    var puntosDeVida = 100
    const fuerza

    method estaConVida() = puntosDeVida > 0
    method puntosDeVida() = puntosDeVida
    method fuerza() = fuerza
    method destreza()
    
    // Crear un grupo juntándose con otro gladiador
    method crearGrupo(unGladiador) {
        const grupo = new GrupoDeGladiadores()
        grupo.agregarGladiador(self)
        grupo.agregarGladiador(unGladiador)
        return grupo
    }
    
    // Recibir daño (no puede bajar de 0)
    method dañoInfligido(puntos) { puntosDeVida = 0.max(puntosDeVida - puntos) }
    
    method poderDeAtaque()
    
    // Atacar a otro gladiador (solo si está vivo)
    method atacar(unGladiador) {
        if (self.estaConVida()) {
            unGladiador.dañoInfligido(self.poderDeAtaque() - unGladiador.defensa())
        }
    }
    
    // Pelear con otro gladiador: ataque y contraataque
    method pelear(unGladiador) {
        self.atacar(unGladiador)
        unGladiador.atacar(self)
    }
    
    // Curar al gladiador (restaura vida a 100)
    method curar() { puntosDeVida = 100 }
}

// Mirmillones: gladiadores clásicos con un arma y armadura
class LosMirmillones inherits Gladiador {
    var arma
    var armadura

    method cambiarArma(unArma) { arma = unArma }
    method cambiarArmadura(unaArmadura) { armadura = unaArmadura }
    
    // Defensa = puntos de armadura + destreza
    method defensa() = armadura.puntosDeDefensa(self) + self.destreza()
    
    // Destreza fija de 15
    override method destreza() = 15
    
    // Poder de ataque = poder del arma + fuerza
    override method poderDeAtaque() = arma.poderDeAtaque() + self.fuerza()
    
    // Crear grupo con nombre "mirmillolandia"
    override method crearGrupo(unGladiador) {
        const grupo = super(unGladiador)
        grupo.establecerNombre("mirmillolandia")
        return grupo
    }
}

// Dimachaerus: gladiadores con múltiples armas y sin armadura
class LosDimachaerus inherits Gladiador {
    const armas = [] 
    var destreza

    method agregarArma(unArma) { armas.add(unArma) }
    method quitarArma(unArma) { armas.remove(unArma) }
    
    // Fuerza fija de 10
    override method fuerza() = 10
    
    // Defensa = mitad de la destreza
    method defensa() = self.destreza() * 0.5
    
    override method destreza() = destreza
    
    // Poder de ataque = fuerza + suma de poderes de todas las armas
    override method poderDeAtaque() = self.fuerza() + armas.sum({ a => a.poderDeAtaque() })
    
    // Al atacar, aumenta destreza en 1
    override method atacar(unGladiador) {
        super(unGladiador)
        destreza += 1
    }
    
    // Crear grupo con nombre "D-X" donde X es la suma de poderes
    override method crearGrupo(unGladiador) {
        const grupo = super(unGladiador)
        grupo.establecerNombre("D-" + (self.poderDeAtaque() + unGladiador.poderDeAtaque()))
        return grupo
    }
}

// Grupo de gladiadores que pueden combatir
class GrupoDeGladiadores {
    var cantidadDePeleasDisputadas = 0
    const gladiadores = []
    var nombre = ""

    method nombre() = nombre
    method incrementarPeleasDisputadas() { cantidadDePeleasDisputadas += 1 }
    method establecerNombre(unNombre) { nombre = unNombre }
    method cantidadDePeleasDisputadas() = cantidadDePeleasDisputadas
    
    // Agregar un gladiador al grupo
    method agregarGladiador(gladiador) { gladiadores.add(gladiador) }
    
    // Quitar un gladiador del grupo
    method quitarGladiador(gladiador) { gladiadores.remove(gladiador) }
    
    // Obtener gladiadores con vida disponible
    method gladiadoresConVida() = gladiadores.filter({ g => g.estaConVida() })
    
    // Seleccionar al campeón (el más fuerte con vida)
    method campeon() = self.gladiadoresConVida().max({ g => g.fuerza() })
    
    // Pelear contra otro grupo en 3 rounds
    method pelear(grupo) {
        3.times({ _ =>
            const miCampeon = self.campeon()
            const suCampeon = grupo.campeon()
            miCampeon.pelear(suCampeon)
        })
        self.incrementarPeleasDisputadas()
        grupo.incrementarPeleasDisputadas()
    }
    
    // Curar a todos los gladiadores del grupo
    method curarTodos() { gladiadores.forEach({ g => g.curar() }) }
}