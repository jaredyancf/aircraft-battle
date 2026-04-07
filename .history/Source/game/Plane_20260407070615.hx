package game;

import openfl.utils.QName;
import openfl.display.Sprite;

class Plane extends Sprite {
	var delay:Int = 0;

	var level:Int = 0;

	var bullets:Array<Bullet> = [];

	public function new() {
		super();

		this.graphics.beginFill(0xFF0000);
		this.graphics.drawRect(0, 0, 50, 50);
		this.graphics.endFill();
	}

	public function onFrame() {
		delay--;
		if (delay <= 0) {
			this.sendBullet();

			delay = 2;
		}
		var len = bullets.length;

		while (len > 0) {
			len--;
			var bullet = bullets[len];
			bullet.onFrame();
			if (bullet.y < -20) {
				bullet.parent.removeChild(bullet);
				bullets.remove(bullet);
			}
		}
	}

	public function sendBullet() {
		switch (level) {
			case 0:
				var bullet:Bullet = new Bullet();

				this.parent.addChild(bullet);
				bullet.x = this.x + 25;
				bullet.y = this.y;

				bullets.push(bullet);
			case 1:
				var bullet:Bullet = new Bullet();

				this.parent.addChild(bullet);
				bullet.x = this.x + 25;
				bullet.y = this.y;

				bullets.push(bullet);

				
				var bullet:Bullet = new Bullet();

				this.parent.addChild(bullet);
				bullet.x = this.x + 25;
				bullet.y = this.y;

				bullets.push(bullet);
			case 2:
		}
	}

	public function testHitEnemy(array:Array<Enemy>):HitResult {
		// var penemy:Enemy = null;
		var data:HitResult = {
			bullets: [],
		};
		// for (enemy in array) {
		// 	for (bullet in bullets) {
		// 		if (bullet.hitTestObject(enemy)) {
		// 			// penemy = enemy;
		// 			return enemy;
		// 		}
		// 	}
		// }

		// return null;

		for (bullet in bullets) {
			for (enemy in array) {
				if (bullet.hitTestObject(enemy)) {
					data.bullets.push({
						bullet: bullet,
						enemy: enemy,
					});

					break;
				}
			}
		}

		return data;
	}

	public function removeBullet(bullet:Bullet) {
		// throw new haxe.exceptions.NotImplementedException();
		bullet.parent.removeChild(bullet);
		bullets.remove(bullet);
	}
}

typedef HitResult = {
	bullets:Array<{
		bullet:Bullet,
		enemy:Enemy,
	}>,
}
