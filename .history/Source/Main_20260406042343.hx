package;

import game.Enemy;
import game.Plane;
import openfl.ui.Mouse;
import openfl.events.MouseEvent;
import openfl.events.Event;
import openfl.display.Bitmap;
import openfl.display.BitmapData;
import openfl.display.Sprite;
import openfl.Assets;

class Main extends Sprite {
	var time:Int;
	var plane:Plane;
	var enemy:Enemy;

	public function new() {
		super();

		enemy = new Enemy();
		this.addChild(enemy);
		enemy.x = stage.stageWidth / 2;
		enemy.y = stage.stageHeight / 2;

		plane = new Plane();
		this.addChild(plane);
		this.addEventListener(Event.ENTER_FRAME, onFrame);
		stage.addEventListener(MouseEvent.MOUSE_MOVE, onMove);
	}

	private function onMove(e:MouseEvent) {
		plane.x = this.mouseX - 25;
		plane.y = this.mouseY - 25;
	}

	private function onFrame(e:Event) {
		time--;
		if (time <= 0) {
			this.removeChild(enemy);
			this.removeEventListener(Event.ENTER_FRAME, onFrame);
			this.addChild(new GameOver());
		}
		plane.onFrame();
	}
}
