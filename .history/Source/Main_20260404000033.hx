package;

import openfl.ui.Mouse;
import openfl.events.MouseEvent;
import openfl.events.Event;
import openfl.display.Bitmap;
import openfl.display.BitmapData;
import openfl.display.Sprite;
import openfl.Assets;

class Main extends Sprite {
	var bitmap:Bitmap;

	public function new() {
		super();


		graphics.beginFill(0x630606, 1); // 透明填充
		graphics.drawRect(0, 0, 800, 600); // 设置合适的大小
		graphics.endFill();
   
		bitmap = new Bitmap(Assets.getBitmapData("assets/rose.png"));
		this.addChild(bitmap);

		this.addEventListener(Event.ENTER_FRAME, function(e:Event):Void {
			bitmap.x++;
			bitmap.y++;
		});
		this.addEventListener(MouseEvent.CLICK, function(e:MouseEvent) {
			trace("cliceeeeeked  again", e.currentTarget);
		});
	}

	
}
