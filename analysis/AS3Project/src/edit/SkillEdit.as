package edit
{
   import com.bit101.components.HBox;
   import com.bit101.components.PushButton;
   import com.bit101.components.ScrollPane;
   import com.bit101.components.Style;
   import com.bit101.components.VBox;
   import com.bit101.components.Window;
   import com.game.engine.character.ActionState;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.system.System;
   import models.GameData;
   import models.managers.BehaviorManager;
   import models.managers.SkillModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.horses.HorseEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.Ytu2Entity;
   import viewers.entitys.man.YtuEntity;
   import viewers.entitys.weapons.MagicWeaponEntity;
   
   public class SkillEdit extends Window
   {
      
      public var man:PlayerEntity;
      
      private var self:SkillEdit;
      
      private var h:HBox;
      
      private var _currSkillPane:ScrollPane;
      
      private var currSkc:SkillConfigVO;
      
      private var _currAc:String;
      
      private var currSkillBtn:SButton;
      
      private var btns:Array = [];
      
      public function SkillEdit()
      {
         Style.fontName = "宋体";
         Style.embedFonts = false;
         Style.fontSize = 12;
         Style.setStyle("dark");
         var _loc3_:DisplayObjectContainer = GameData.stage;
         var _loc2_:Number = 0;
         var _loc4_:Number = 0;
         var _loc1_:String = "技能编辑-点击 测试 后剪切板自动复制数据";
         super(_loc3_,_loc2_,_loc4_,_loc1_);
         if(_loc3_)
         {
            _loc3_.addEventListener("openSkillParam",this.openSkillParam);
            _loc3_.addEventListener("openNextSkillParam",this.openNextSkillParam);
            _loc3_.addEventListener("openSkillAsset",this.openSkillAsset);
            _loc3_.addEventListener("onTest",this.onTest);
         }
         else
         {
            this.addEventListener("addedToStage",this.addtostage);
         }
      }
      
      protected function addtostage(param1:Event) : void
      {
         var v:VBox;
         var anam:Array;
         var ar:Array;
         var i:int;
         var n:String;
         var b:SButton;
         var event:Event = param1;
         this.stage.addEventListener("openSkillParam",this.openSkillParam);
         this.stage.addEventListener("openNextSkillParam",this.openNextSkillParam);
         this.stage.addEventListener("openSkillAsset",this.openSkillAsset);
         v = new VBox(h);
         anam = ActionState.ATTACK_NAMES;
         ar = anam.concat();
         ar.sort();
         i = 0;
         while(i < ar.length)
         {
            n = ar[i];
            b = new SButton(v,0,0,ar[i],function(param1:*):*
            {
               if(self.currSkillBtn)
               {
                  self.currSkillBtn.selected = false;
               }
               self.showSkill(param1.target.data);
               self.currSkillBtn = param1.target;
            });
            b.toggle = true;
            b.data = n;
            btns.push(b);
            i = i + 1;
         }
      }
      
      protected function ondirClick(param1:MouseEvent) : void
      {
         var _loc2_:int = this.man.direction * -1;
         this.man.setDirection(_loc2_);
      }
      
      override protected function init() : void
      {
         super.init();
         setSize(500,590);
         this.hasCloseButton = true;
         self = this;
         h = new HBox(this);
      }
      
      private function openSkillParam(param1:*) : void
      {
         var _loc2_:SkillParamWindow = new SkillParamWindow(this.currSkc,this.stage);
         _loc2_.setSize(500,600);
      }
      
      private function openNextSkillParam(param1:*) : void
      {
         var skc:SkillConfigVO;
         var sw:SkillParamWindow;
         var pp:PushButton;
         var e:* = param1;
         if(e.data.nextSkillId > 0)
         {
            skc = SkillModelManager.getIns().getSkillConfigVOByID(e.data.nextSkillId);
            sw = new SkillParamWindow(skc,e.target);
            sw.setSize(500,600);
         }
         else
         {
            pp = new PushButton(stage,stage.mouseX,stage.mouseY,"表先建",function(param1:*):void
            {
               pp.parent.removeChild(pp);
            });
         }
      }
      
      private function openSkillAsset(param1:*) : void
      {
         var _loc2_:SkillAssetWindow = new SkillAssetWindow(this.man,this.stage,0,0,"素材");
         _loc2_.setData(param1.data);
         _loc2_.setSize(400,600);
      }
      
      private function showSkill(param1:String, param2:SkillConfigVO = null) : void
      {
         var _loc13_:SkillConfigVO = null;
         var _loc9_:ScrollPane = null;
         var _loc8_:VBox = null;
         var _loc4_:SButton = null;
         var _loc3_:Array = null;
         var _loc12_:* = undefined;
         var _loc5_:int = 0;
         var _loc7_:Object = null;
         var _loc6_:int = 0;
         var _loc11_:int = ActionState.getStateByName(param1);
         trace(param1,_loc11_);
         if(!param2)
         {
            _loc13_ = this.toPlay(param1);
         }
         else
         {
            _loc13_ = param2;
            currSkc = param2;
         }
         if(_currSkillPane && _currSkillPane.parent)
         {
            _currSkillPane.parent.removeChild(_currSkillPane);
         }
         if(_loc13_)
         {
            _loc9_ = new ScrollPane(h);
            this._currSkillPane = _loc9_;
            _loc8_ = new VBox(_loc9_);
            _loc8_.width = 200;
            _loc4_ = new SButton(_loc8_,0,0,"测试",this.onTest);
            _loc3_ = [];
            _loc12_ = _loc13_.xml.children();
            for each(var _loc10_ in _loc12_)
            {
               if(_loc13_.hasOwnProperty(_loc10_.name()))
               {
                  _loc3_.push({
                     "key":_loc10_.name(),
                     "value":_loc13_[_loc10_.name()]
                  });
               }
            }
            _loc3_.sortOn("key");
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               if(_loc3_[_loc5_].key == "param")
               {
                  _loc7_ = _loc3_.splice(_loc5_,1)[0];
                  _loc3_.unshift(_loc7_);
                  break;
               }
               _loc5_++;
            }
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               new SField(_loc3_[_loc6_].key,_loc3_[_loc6_].key,_loc3_[_loc6_].value,null,_loc13_,_loc8_);
               _loc6_++;
            }
            _loc9_.height = Math.min(590,_loc8_.height + 20);
            _loc9_.width = Math.min(220,_loc8_.width + 20);
         }
      }
      
      private function onTest(param1:*) : void
      {
         var _loc4_:SkillConfigVO = this.toPlay(this._currAc);
         trace(_loc4_.param);
         var _loc5_:String = _loc4_.param;
         var _loc2_:Object = JSON.parse(_loc5_);
         for each(var _loc3_:Object in _loc2_)
         {
            delete _loc3_["__id"];
            if(_loc3_.hasOwnProperty("fixedAssetDir"))
            {
               if(_loc3_.fixedAssetDir == 0)
               {
               }
            }
            if(_loc3_.hasOwnProperty("dir") && _loc3_.dir == 0)
            {
               delete _loc3_.dir;
            }
            if(_loc3_.hasOwnProperty("skillId") && _loc3_.skillId == 0)
            {
               delete _loc3_.skillId;
            }
            if(_loc3_.hasOwnProperty("onceSpeedY") && _loc3_.onceSpeedY == 0)
            {
               delete _loc3_.onceSpeedY;
            }
            if(_loc3_.hasOwnProperty("assetNoVertical") && _loc3_.assetNoVertical == 0)
            {
               delete _loc3_.assetNoVertical;
            }
            if(_loc3_.hasOwnProperty("collideGroundBomb") && _loc3_.collideGroundBomb == 0)
            {
               delete _loc3_.collideGroundBomb;
            }
            if(_loc3_.hasOwnProperty("circleBody") && _loc3_.circleBody == 0)
            {
               delete _loc3_.circleBody;
            }
            if(_loc3_.hasOwnProperty("attackedRemoveBuffs") && _loc3_.attackedRemoveBuffs == "")
            {
               delete _loc3_.attackedRemoveBuffs;
            }
            if(_loc3_.hasOwnProperty("reverseCollideWall") && _loc3_.reverseCollideWall == 0)
            {
               delete _loc3_.reverseCollideWall;
            }
            if(_loc3_.hasOwnProperty("nextInheritAngle") && _loc3_.nextInheritAngle == 0)
            {
               delete _loc3_.nextInheritAngle;
            }
            if(_loc3_.hasOwnProperty("nextInheritAngle2") && _loc3_.nextInheritAngle2 == 0)
            {
               delete _loc3_.nextInheritAngle2;
            }
            if(_loc3_.hasOwnProperty("useBulletPosition") && _loc3_.useBulletPosition == 0)
            {
               delete _loc3_.useBulletPosition;
            }
            if(_loc3_.hasOwnProperty("useTargetCenter") && _loc3_.useTargetCenter == 0)
            {
               delete _loc3_.useTargetCenter;
            }
            if(_loc3_.hasOwnProperty("updateByBody_Dir") && _loc3_.updateByBody_Dir == 1)
            {
               delete _loc3_.updateByBody_Dir;
            }
            if(_loc3_.hasOwnProperty("collideWallBomb") && _loc3_.collideWallBomb == 0)
            {
               delete _loc3_.collideWallBomb;
            }
            if(_loc3_.hasOwnProperty("stayGround") && _loc3_.stayGround == 0)
            {
               delete _loc3_.stayGround;
            }
            if(_loc3_.hasOwnProperty("destroyDelay") && _loc3_.destroyDelay < 1)
            {
               delete _loc3_.destroyDelay;
            }
            if(_loc3_.hasOwnProperty("delayShoot") && _loc3_.delayShoot < 1)
            {
               delete _loc3_.delayShoot;
            }
            if(_loc3_.hasOwnProperty("limitInScreen") && _loc3_.limitInScreen == 0)
            {
               delete _loc3_.limitInScreen;
            }
            if(_loc3_.hasOwnProperty("startAngle") && _loc3_.startAngle == 0)
            {
               delete _loc3_.startAngle;
            }
            if(_loc3_.hasOwnProperty("locateCenter") && _loc3_.locateCenter == 0)
            {
               delete _loc3_.locateCenter;
            }
            if(_loc3_.hasOwnProperty("delByDead") && _loc3_.delByDead == 0)
            {
               delete _loc3_.delByDead;
            }
            if(_loc3_.hasOwnProperty("scaleVerticalBullet") && _loc3_.scaleVerticalBullet == 0)
            {
               delete _loc3_.scaleVerticalBullet;
            }
         }
         _loc5_ = JSON.stringify(_loc2_);
         System.setClipboard(_loc5_);
      }
      
      private function toPlay(param1:String) : SkillConfigVO
      {
         var _loc2_:* = undefined;
         var _loc3_:int = ActionState.getStateByName(param1);
         trace("toPlay",param1,_loc3_);
         if(this.man)
         {
            if(man is MagicWeaponEntity || man is HorseEntity || man is YtuEntity || man is Ytu2Entity)
            {
               this.man.skill(_loc3_);
            }
            else
            {
               this.man.toAttack(_loc3_);
            }
            currSkc = this.man.getSkillConfigVo(_loc3_);
            _loc2_ = this.man.getSkillConfigVo(_loc3_);
         }
         else if(!currSkc)
         {
            currSkc = getTestSkc();
         }
         this._currAc = param1;
         return currSkc;
      }
      
      private function getTestSkc() : SkillConfigVO
      {
         var _loc1_:SkillConfigVO = null;
         _loc1_ = new SkillConfigVO();
         _loc1_.xml = <RECORD>
				<id>2181307</id>
				<name>九天玄女技能5-太极八卦</name>
				<type>1</type>
				<heartType />
				<sort>0</sort>
				<skillToward>0</skillToward>
				<skillScope>-1200,1200,-600,600</skillScope>
				<hitRangeType>0</hitRangeType>
				<hitStartFrame>0</hitStartFrame>
				<rangeFront>999</rangeFront>
				<rangeBehind>-999</rangeBehind>
				<subSkillID />
				<mpHurt>0</mpHurt>
				<skillDefault>1</skillDefault>
				<skillAdd>0</skillAdd>
				<horseSkillAdd>0</horseSkillAdd>
				<skillCountAdd>0</skillCountAdd>
				<alone>0</alone>
				<isAttOneMan>0</isAttOneMan>
				<attMax>1</attMax>
				<attInterval>0</attInterval>
				<circleSize />
				<circleTime />
				<moveFrame />
				<moveSpeed>0</moveSpeed>
				<moveTime>0</moveTime>
				<arrow>0</arrow>
				<assetLink />
				<shootFrame>-1</shootFrame>
				<shootSpeedX>0</shootSpeedX>
				<shootSpeedY>0</shootSpeedY>
				<gravity>0</gravity>
				<shootTime>-1</shootTime>
				<shootDisDelay>0</shootDisDelay>
				<shootThrough>1</shootThrough>
				<x>0</x>
				<y>0</y>
				<summonMonster />
				<summonCoord />
				<summonNumMax>-1</summonNumMax>
				<summonMonsterInherit>0</summonMonsterInherit>
				<buffId />
				<myBuff>46000301</myBuff>
				<summonBuff />
				<buffLevInterval />
				<myBuffLevInterval>1000</myBuffLevInterval>
				<summonBuffLevInterval />
				<attackedMoveDir>0</attackedMoveDir>
				<slowFrame />
				<shakeFrame />
				<mustShakeFrame />
				<hurtDelay>0</hurtDelay>
				<stiff>334</stiff>
				<targetMove>32,42</targetMove>
				<protectPoint>3334</protectPoint>
				<addXP>0</addXP>
				<consumeMP>0</consumeMP>
				<consumeXP>0</consumeXP>
				<cd>0</cd>
				<priority>0</priority>
				<resourceId />
				<hitSound />
				<monsterTalkId>-1</monsterTalkId>
				<talkProbability>1</talkProbability>
				<awakeningId />
				<description />
				<param></param>
				</RECORD>

				;
         _loc1_.param = "[{\"type\":\"teleport\",\"offsetX\":-50,\"offsetY\":0,\"shootFrame\":2},{\"type\":\"addBuff\",\"shootFrame\":0,\"buffIds\":[46000301,1003001]}]";
         return _loc1_;
      }
      
      override protected function onClose(param1:MouseEvent) : void
      {
         super.onClose(param1);
         parent.removeEventListener("openSkillParam",this.openSkillParam);
         parent.removeEventListener("openNextSkillParam",this.openNextSkillParam);
         parent.removeEventListener("openSkillAsset",this.openSkillAsset);
         parent.removeEventListener("onTest",this.onTest);
         this.destroy();
      }
      
      public function setMan(param1:PlayerEntity) : void
      {
         var v1:VBox;
         var db:SButton;
         var v:VBox;
         var anam:Array;
         var ar:Array;
         var i:int;
         var n:String;
         var b:SButton;
         var _firstMonster:PlayerEntity = param1;
         if(!_firstMonster)
         {
            return;
         }
         this.man = _firstMonster;
         BehaviorManager.getIns().removeAIByEntity(this.man.userVo.entitieId);
         this.man.setIsEdit(true);
         v1 = new VBox(h);
         db = new SButton(v1,0,0,"朝向");
         db.addEventListener("click",this.ondirClick);
         v = new VBox(h);
         anam = ActionState.ATTACK_NAMES;
         ar = anam.concat();
         ar.sort();
         btns.length = 0;
         i = 0;
         while(i < ar.length)
         {
            n = ar[i];
            if(man.manConfigVo && man.manConfigVo[n])
            {
               b = new SButton(v,0,0,ar[i],function(param1:*):*
               {
                  if(self.currSkillBtn)
                  {
                     self.currSkillBtn.selected = false;
                  }
                  self.showSkill(param1.target.data);
                  self.currSkillBtn = param1.target;
                  self.stage.focus = null;
               });
               b.toggle = true;
               b.data = n;
               btns.push(b);
            }
            else if(man is MagicWeaponEntity)
            {
               if(n == "effect1" || n == "effect2")
               {
                  b = new SButton(v,0,0,ar[i],function(param1:*):*
                  {
                     if(self.currSkillBtn)
                     {
                        self.currSkillBtn.selected = false;
                     }
                     self.showSkill(param1.target.data);
                     self.currSkillBtn = param1.target;
                  });
                  b.toggle = true;
                  b.data = n;
                  btns.push(b);
               }
            }
            i = i + 1;
         }
      }
      
      public function setSzSkill(param1:SkillConfigVO) : void
      {
         var v:VBox;
         var anam:Array;
         var ar:Array;
         var i:int;
         var n:String;
         var b:SButton;
         var skc:SkillConfigVO = param1;
         var v1:VBox = new VBox(h);
         var db:SButton = new SButton(v1,0,0,"朝向");
         db.addEventListener("click",this.ondirClick);
         v = new VBox(h);
         anam = ActionState.ATTACK_NAMES;
         ar = anam.concat();
         ar.sort();
         btns.length = 0;
         i = 0;
         while(i < ar.length)
         {
            n = ar[i];
            if(n == "effect1")
            {
               b = new SButton(v,0,0,ar[i],function(param1:*):*
               {
                  if(self.currSkillBtn)
                  {
                     self.currSkillBtn.selected = false;
                  }
                  self.showSkill(null,skc);
                  self.currSkillBtn = param1.target;
               });
               b.toggle = true;
               b.data = n;
               btns.push(b);
            }
            i = i + 1;
         }
      }
      
      public function destroy() : void
      {
         if(this.parent)
         {
            this.parent.removeEventListener("openSkillParam",this.openSkillParam);
         }
         if(this.parent)
         {
            this.parent.removeEventListener("openSkillAsset",this.openSkillAsset);
         }
         if(this.parent)
         {
            this.parent.removeEventListener("onTest",this.onTest);
         }
         this.removeChildren();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
   }
}

