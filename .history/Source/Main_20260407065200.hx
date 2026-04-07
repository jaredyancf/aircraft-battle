package;

import openfl.Lib;
import openfl.errors.Error;
import game.Bullet;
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
	var time:Int = 0;
	var plane:Plane;
	var enemy:Enemy;
	var enemys:Array<Enemy> = [];

	public function new() {
		super();

		plane = new Plane();
		this.addChild(plane);
		this.addEventListener(Event.ENTER_FRAME, onFrame);
		stage.addEventListener(MouseEvent.MOUSE_MOVE, onMove);
	}

	private function onMove(e:MouseEvent) {
		plane.x = this.mouseX - 25;
		plane.y = this.mouseY - 25;
	}

	private function createEnemy() {
		enemy = new Enemy();
		this.addChild(enemy);
		enemy.x = Math.random() * stage.stageWidth;
		enemy.y = -25;
		enemys.push(enemy);
	}

	private function onFrame(e:Event) {
		time--;
		if (time <= 0) {
			this.createEnemy();
			time = 10;
		}
		plane.onFrame();
		var enemyLen = enemys.length;
		while (enemyLen > 0) {
			enemyLen--;
			enemy = enemys[enemyLen];
			enemy.onFrame();
			if (plane.hitTestObject(enemy))
				Lib.setTimeout(function() {
					throw "Game Over";
				}, 10);

			if (enemy.y >= stage.stageHeight)
				this.removeEnemy(enemy);
		}

		var hit:HitResult = plane.testHitEnemy(enemys);
		if (hit.bullets.length != 0) {
			for (obj in hit.bullets) {

				var bullet = obj.bullet;
				var enemy = obj.enemy;
				enemy.onHurt(Bullet.hurt);

				if (enemy.hp == 0) {
					this.removeEnemy(enemy);
				}

				
				plane.removeBullet(bullet);
			}
		}
	}

	function removeEnemy(enemy:Enemy) {
		// throw new haxe.exceptions.NotImplementedException();

		enemy.parent.removeChild(enemy);
		enemys.remove(enemy);
	}
}
