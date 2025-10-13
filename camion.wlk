import cosas.*

object camion {
	const property cosas = #{}
	const tara = 1000
	const pesoMaximo = 2500
	
	// Carga y descarga
	method cargar(unaCosa) {
		if (cosas.contains(unaCosa)) {
			self.error("No se puede cargar algo ya cargado")
		}
		cosas.add(unaCosa)
	}
	
	method descargar(unaCosa) {
		if (!cosas.contains(unaCosa)) {
			self.error("No se puede descargar lo que no contiene el camión")
		}
		cosas.remove(unaCosa)
	}
	
	// Todo peso par
	method todoPesoPar() {
		return cosas.all({ c => c.peso().even() })
	}
	
	// Hay alguno que pesa
	method hayAlgunoQuePesa(peso) {
		return cosas.any({ c => c.peso() == peso })
	}
	
	// Peso total: tara + carga
	method pesoTotal() {
		return tara + cosas.sum({ c => c.peso() })
	}
	
	// Excedido de peso
	method excedidoDePeso() {
		return self.pesoTotal() > pesoMaximo
	}
	
	// El de nivel
	method elDeNivel(nivel) {
		return cosas.find({ c => c.nivelPeligrosidad() == nivel })
	}
	
	// Cosas peligrosas
	method objetosQueSuperanPeligrosidad(nivel) {
		return cosas.filter({ c => c.nivelPeligrosidad() > nivel })
	}
	
	method objetosMasPeligrososQue(cosa) {
		return cosas.filter({ c => c.nivelPeligrosidad() > cosa.nivelPeligrosidad() })
	}
	
	// Puede circular en ruta
	method puedeCircularEnRuta(nivelMaxPeligrosidad) {
		return !self.excedidoDePeso() && 
		       self.objetosQueSuperanPeligrosidad(nivelMaxPeligrosidad).isEmpty()
	}
	
	// Tiene algo que pesa entre
	method tieneAlgoQuePesaEntre(min, max) {
		return cosas.any({ c => c.peso() >= min && c.peso() <= max })
	}
	
	// Cosa más pesada
	method cosaMasPesada() {
		return cosas.max({ c => c.peso() })
	}
	
	// Pesos
	method pesos() {
		return cosas.map({ c => c.peso() })
	}
	
	// Total bultos
	method totalBultos() {
		return cosas.sum({ c => c.bultos() })
	}
	
	// Accidente
	method sufrirAccidente() {
		cosas.forEach({ c => c.sufrirAccidente() })
	}
	
	// Transporte
	method transportar(destino, camino) {
		if (!camino.puedePasar(self)) {
			self.error("El camino no permite el transporte")
		}
		destino.recibir(cosas)
		cosas.clear()
	}
}

// Ruta 9: nivel de peligrosidad 20
object rutaNueve {
	method puedePasar(camion) {
		return camion.puedeCircularEnRuta(20)
	}
}

// Caminos vecinales: peso máximo configurable
object caminosVecinales {
	var property pesoMaximo = 0
	
	method puedePasar(camion) {
		return camion.pesoTotal() <= pesoMaximo
	}
}
