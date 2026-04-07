package game;

import openfl.display.Sprite;

class Bullet extends Sprite {
	var speed:Int =20;
	public  static var hurt:Int=1;

	public function new() {
		super();

		this.graphics.beginFill(0xd51edd0d);
		this.graphics.drawRect(-5, -20, 10, 40);
		this.graphics.endFill();
	}

	public function onFrame() {
		this.y -= speed;
	}
}
