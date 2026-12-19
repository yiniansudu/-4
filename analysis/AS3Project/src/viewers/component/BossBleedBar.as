package viewers.component
{
   import com.game.net.AssetManager;
   import com.game.view.component.Component;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.vo.UserVO;
   
   public class BossBleedBar extends Component
   {
      
      private var _mcMask:MovieClip;
      
      private var _userVo:UserVO;
      
      private var bar:MovieClip;
      
      private var txt_bossName:TextField;
      
      private var _textFormat_normal:TextFormat;
      
      private var _textFormat_em:TextFormat;
      
      private var loodmc:TextField;
      
      private var ttf:TextFormat;
      
      public function BossBleedBar()
      {
         super();
      }
      
      public function get userVo() : UserVO
      {
         return _userVo;
      }
      
      override public function initialization() : void
      {
         super.initialization();
         var _loc1_:Class = AssetManager.getIns().getClass("mission","boosBleedBar");
         bar = new _loc1_();
         addChild(bar);
         txt_bossName = bar.txt_bossName;
         var _loc2_:TextField = new TextField();
         _loc2_.autoSize = "left";
         _loc2_.embedFonts = true;
         _textFormat_normal = txt_bossName.defaultTextFormat;
         _loc2_.defaultTextFormat = _textFormat_normal;
         _textFormat_em = new TextFormat(_textFormat_normal.font,_textFormat_normal.size,16726469,_textFormat_normal.bold);
         txt_bossName.visible = false;
         _loc2_.x = txt_bossName.x;
         _loc2_.y = txt_bossName.y;
         bar.addChild(_loc2_);
         _loc2_.filters = txt_bossName.filters;
         _loc2_.selectable = false;
         txt_bossName = _loc2_;
         _mcMask = bar.mcMask;
         ttf = new TextFormat();
         ttf.size = 12;
         ttf.color = 16777215;
         ttf.bold = true;
         ttf.align = "center";
         loodmc = new TextField();
         loodmc.text = "血条";
         loodmc.x = -35;
         loodmc.y = -5;
         loodmc.width = 150;
         loodmc.setTextFormat(ttf);
         bar.addChild(loodmc);
         var isHealthBarVisible:int = int(LocalServerMethod.gameConfig.isHealthBarVisible.number);
         if(isHealthBarVisible == 1)
         {
            loodmc.visible = true;
         }
         else
         {
            loodmc.visible = false;
         }
      }
      
      public function update(param1:Number) : void
      {
         _mcMask.scaleX = param1;
      }
      
      public function updateNumber(hp:Number, hpMax:Number) : void
      {
         loodmc.text = hp + "/" + hpMax + "(" + (100 * hp / hpMax).toFixed(2).toString() + "%)";
         loodmc.setTextFormat(ttf);
      }
      
      public function setUserVo(param1:UserVO) : void
      {
         this._userVo = param1;
         txt_bossName.text = this._userVo.name;
         if(param1.configVo.difficult == 1)
         {
            txt_bossName.setTextFormat(_textFormat_em);
         }
         else
         {
            txt_bossName.setTextFormat(_textFormat_normal);
         }
         update(param1.hp / param1.hpMax);
         updateNumber(param1.hp,param1.hpMax);
         if(txt_bossName.textWidth > 86)
         {
            txt_bossName.x -= txt_bossName.textWidth - 86;
         }
      }
   }
}

