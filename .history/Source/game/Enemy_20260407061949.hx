package game;

import openfl.display.Sprite;

class Enemy extends Sprite {
	public var hp:Int = 15;

	public function new() {
		super();
		this.graphics.beginFill(0xFF070707);
		this.graphics.drawCircle(0, 0, 25);
		this.graphics.endFill();
	}

	public function onFrame() {
		this.y += 3;
	}

	public function onHurt(hurt:Int) {
		hp -= hurt;
		trace("hp -1");
		if (hp < 0)
			hp = 0;
	}
}
