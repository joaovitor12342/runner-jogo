extends Node2D

@export var velocidade: int

func _ready() -> void:
	velocidade = 400

func _process(delta: float) -> void:
	
	$Status/Vida.text = "Vidas: " + str(int($Jogador.vidas))
	$Status/Pontos.text = "Pontos: " + str($Jogador.pontos)
  
	$Fundo.position.x -= velocidade * delta * 0.05
	$Fundo2.position.x -= velocidade * delta * 0.05

	if $Fundo.position.x < -1152:
		$Fundo.position.x = 1152
	if $Fundo2.position.x < -1152:
		$Fundo2.position.x = 1152

	$MeioAzul.position.x -= velocidade * delta * 0.3
	$MeioAzul2.position.x -= velocidade * delta * 0.3
	$MeioPreto.position.x -= velocidade * delta * 0.6
	$MeioPreto2.position.x -= velocidade * delta * 0.6

	if $MeioAzul.position.x < -1152:
		$MeioAzul.position.x = 1152
	if $MeioAzul2.position.x < -1152:
		$MeioAzul2.position.x = 1152
		
	if $MeioPreto.position.x < -1152:
		$MeioPreto.position.x = 1152
	if $MeioPreto2.position.x < -1152:
		$MeioPreto2.position.x = 1152

	$Chão.position.x -= velocidade * delta * 2
	$Chão2.position.x -= velocidade * delta * 2

	if $Chão.position.x < -1152:
		$Chão.position.x = 1152
	if $Chão2.position.x < -1152:
		$Chão2.position.x = 1152
