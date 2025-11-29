package game;

import objects.Card.WildSprite;
import flixel.FlxState;

class PlayState extends FlxState
{
	override public function create() {
		super.create();

		add(new Card(0, 0, 100, 8, RED));
	}

	override public function update(elapsed:Float) {
		super.update(elapsed);
	}
}
