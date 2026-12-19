package controllers
{
   import com.adobe.images.JPGEncoder;
   import com.adobe.images.PNGEncoder;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.net.FileReference;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.entitys.man.RoleDisplay;
   
   public class SaveBitmapCmd extends SimpleCommand
   {
      
      public function SaveBitmapCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:BitmapData = null;
         var _loc2_:JPGEncoder = null;
         var _loc8_:FileReference = null;
         var _loc7_:UserVO = null;
         var _loc11_:RoleDisplay = null;
         var _loc10_:Sprite = null;
         var _loc6_:Sprite = null;
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Bitmap = null;
         if(param1.getBody() == null)
         {
            _loc4_ = new BitmapData(940,590);
            _loc4_.draw(GameData.stage);
            _loc2_ = new JPGEncoder(100);
            _loc8_ = new FileReference();
            _loc8_.save(_loc2_.encode(_loc4_),"imager.jpg");
         }
         else if(param1.getBody() == "role")
         {
            _loc7_ = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo;
            _loc7_ = _loc7_.getCurrentUVO();
            _loc11_ = new RoleDisplay();
            _loc11_.showRoleId(_loc7_.charID,_loc7_);
            _loc10_ = _loc11_.display;
            _loc6_ = new Sprite();
            _loc9_ = 300;
            _loc3_ = 300;
            _loc6_.addChild(_loc10_);
            _loc10_.y = _loc3_ / 1.5;
            _loc10_.x = _loc9_ / 1.5;
            _loc4_ = new BitmapData(_loc9_,_loc3_,true,0);
            _loc4_.draw(_loc6_);
            _loc11_.destory();
            _loc5_ = new Bitmap(_loc4_);
            _loc8_ = new FileReference();
            _loc8_.save(PNGEncoder.encode(_loc4_),"imager.png");
         }
      }
   }
}

