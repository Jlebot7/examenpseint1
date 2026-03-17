Funcion inv <- reabastecerInventario (reab)
	op = reab + inv
	Si op <= 0 O op > 200 Entonces
		Escribir "El inventario esta fuera de rango"
	SiNo
		Escribir "El inventario ha sido actualizado"
		invar = reab + invar
	FinSi
Fin Funcion

Funcion inv <- registrarVenta (vent)
	op = vent - invar
	Si op <= 0 O op > 200 Entonces
		Escribir "El inventario esta fuera de rango"
	SiNo
		Escribir "El inventario ha sido actualizado"
		invar = venta - invar
	Fin Si
Fin Funcion

Funcion inv <- consultarStock (inv)
	stock = invar
	Escribir "el stock total es ", stock, " items"
Fin Funcion

Algoritmo store
	Definir inv, entrada como Entero
	invar = 100
	Repetir
		Escribir "Bienvenido a la tienda"
		Escribir "Seleccione una de las opciones (1-3, 0 para salir)"
		Escribir "1. Consultar stock, 2. Registrar venta, 3. Reabastecer inventario"
		Leer entrada
		Segun entrada Hacer
			0: 
				Escribir "Hasta luego"
			1:	
				inv = invar
				cons = consultarStock(inv)
			2:
				Escribir "Cuantas unidades desea vender?"
				Leer inv
				cons = registrarVenta(inv)
			3:
				Escribir "Cuantas unidades desea ingresar?"
				Leer reab
				cons = reabastecerInventario(reab)
			De Otro Modo:
				Escribir "Opcion invalida"
		Fin Segun
	Hasta Que entrada == 0
	
FinAlgoritmo
