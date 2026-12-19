package modules.jobRank.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import models.constants.ManType;
   import models.managers.ManModelManager;
   import models.proxys.RequestProxy;
   import modules.basic.BasicView;
   import modules.horse.model.HorseModelManager;
   import modules.pet.model.PetModelManager;
   import modules.utils.IconLoad;
   import modules.utils.MenuManager;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class RankItem extends BasicView
   {
      
      protected var txtName:TextField;
      
      protected var txtLevel:TextField;
      
      protected var txtRank:TextField;
      
      protected var txtFight:TextField;
      
      protected var txtUnion:TextField;
      
      protected var rankIcon:MovieClip;
      
      protected var head:MovieClip;
      
      protected var txtFeat:TextField;
      
      protected var txtBattle:TextField;
      
      protected var colors:Array = ["#FFFF00","#C7C2B9","#DE9A68","#000000"];
      
      protected var txtTip:TipEvent;
      
      protected var rid:String;
      
      protected var uid:Number;
      
      protected var index:int = 0;
      
      public function RankItem(param1:Sprite, param2:String)
      {
         this.moduleName = param2;
         if(param1)
         {
            param1.addChild(this);
         }
         this.x = x;
         this.y = y;
         super();
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClip("rankItem");
         rankIcon = mainPanel["rankIcon"];
         head = mainPanel["head"];
         head.scaleY = 0.1;
         rankIcon.gotoAndStop(1);
         this.initText();
         txtTip = new TipEvent(mainPanel);
      }
      
      protected function initText() : void
      {
         txtName = createTextField(117,8,138,25,"left",18,0,false);
         txtUnion = createTextField(290,8,117,25,"center",18,0,false);
         txtFight = createTextField(457,8,110,25,"center",18,0,false);
         txtRank = createTextField(0,8,50,25,"center",18,0,false);
         txtName.name = "txtName";
         txtName.mouseEnabled = true;
         mainPanel.addChild(txtName);
      }
      
      public function setData(param1:Object) : void
      {
         var color:String;
         var config:Object;
         var name:String;
         var petRid:String;
         var data:Object = param1;
         var rank:int = int(data.rank);
         rankIcon.visible = false;
         txtRank.visible = false;
         if(rank < 3)
         {
            color = colors[rank];
            rankIcon.gotoAndStop(rank + 1);
            rankIcon.visible = true;
            this.setGlowFilter(true);
         }
         else
         {
            color = colors[3];
            txtRank.text = String(rank + 1);
            txtRank.visible = true;
            this.setGlowFilter(false);
         }
         if(isPetHorseRank(data) == false)
         {
            txtName.htmlText = TipsManager.selectColor(Unify.getSimpleString(data.name,8),color);
         }
         else
         {
            if(data.type == "pet")
            {
               config = ManModelManager.getIns().getPetConfigById(data.id);
            }
            else
            {
               config = ManModelManager.getIns().getManById(data.id,ManType.HORSE);
            }
            name = data.nickName == "" ? config.name : data.nickName;
            txtName.htmlText = TipsManager.selectColor(Unify.getSimpleString(data.name || "",8),color);
            txtUnion.htmlText = TipsManager.selectColor(Unify.getSimpleString(name,8),color);
         }
         txtFight.htmlText = TipsManager.selectColor(data.score,color);
         this.setValue(data,color);
         txtTip.removeAll();
         if(isPetHorseRank(data) == false)
         {
            index = data.id.split("_p")[1];
            rid = Unify.getRidById(data.id);
            uid = data.id.split("_")[0];
            txtTip.addDisplayEvent("txtName",0,"UID：" + uid + "\n单击查看个人资料");
            txtTip.addClickEvent("txtName",this.createMenu,1);
         }
         else if(false)
         {
            petRid = data.rid || "无数据";
            txtTip.addDisplayEvent("txtName",0,"");
            txtTip.addClickEvent("txtName",function():void
            {
               Unify.copyString(petRid);
            },2);
         }
      }
      
      private function setGlowFilter(param1:Boolean) : void
      {
         var _loc2_:GlowFilter = new GlowFilter(0,1,3,3,4);
         txtName.filters = param1 ? [_loc2_] : null;
         txtUnion.filters = param1 ? [_loc2_] : null;
         txtFight.filters = param1 ? [_loc2_] : null;
         txtRank.filters = param1 ? [_loc2_] : null;
      }
      
      protected function createMenu() : void
      {
         MenuManager.getIns().lookPersonMenu(txtName);
         MenuManager.getIns().backFunction = (function():*
         {
            var callBack:Function;
            return callBack = function(param1:Object):void
            {
               var _loc2_:String = null;
               var _loc3_:RequestProxy = new RequestProxy();
               if(param1 == 0)
               {
                  _loc2_ = "person";
               }
               else if(param1 == 1)
               {
                  _loc2_ = "personalShow";
               }
               Unify.sendNotification("CMD_CREATE_PERSON",{
                  "uid":uid,
                  "rid":rid,
                  "index":index
               },_loc2_);
            };
         })();
         TipsManager.getIns().removeTips();
      }
      
      protected function setValue(param1:Object, param2:String) : void
      {
         var _loc6_:Object = null;
         var _loc7_:String = null;
         var _loc4_:IconLoad = null;
         var _loc3_:int = 0;
         var _loc5_:MovieClip = head.head.container;
         _loc5_.removeChildren();
         if(isPetHorseRank(param1))
         {
            head.head.gotoAndStop(head.head.totalFrames);
            if(param1.type == "pet")
            {
               _loc6_ = PetModelManager.getIns().getPetConfigById(param1.id);
            }
            else
            {
               _loc6_ = HorseModelManager.getIns().getHorseVoById(param1.id);
            }
            _loc7_ = _loc6_.challengeIcon;
            _loc4_ = new IconLoad();
            _loc4_.load(_loc4_.getIconUrlByType("jobRank",_loc7_));
            _loc5_.addChild(_loc4_);
         }
         else
         {
            txtUnion.htmlText = TipsManager.selectColor(param1.leagueName || "------",param2);
            _loc3_ = Unify.getRoleType(param1.charId || 2001);
            head.scaleY = 1;
            head.head.gotoAndStop(_loc3_);
         }
      }
      
      protected function isPetHorseRank(param1:Object) : Boolean
      {
         return param1.hasOwnProperty("nickName");
      }
      
      override public function dispose() : void
      {
         if(txtTip)
         {
            txtTip.dispose();
            txtTip = null;
         }
         super.dispose();
      }
   }
}

