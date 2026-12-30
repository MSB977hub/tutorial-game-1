extends Node
#light mask- what is the layer of coll body
#visibility later- what layer does it collide
#    layer1-ground,moving tiles,coins,both blobs
#    layer2- player hitbox
#    layer3- player render distance

var curr_coins = 0
var saved_coins = 0

func death_coins():
	curr_coins = saved_coins

func save_coins():
	saved_coins = curr_coins
