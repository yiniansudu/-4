package modules.wing.model
{
   import com.game.utils.Singleton;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.QualityColorVo;
   import models.vo.module.TaskVo;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingItemVo;
   import models.vo.wing.WingVo;
   import modules.task.model.TaskModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class WingModelManager extends Singleton
   {
      
      public function WingModelManager()
      {
         super();
      }
      
      public static function getIns() : WingModelManager
      {
         return Singleton.getIns(WingModelManager);
      }
      
      public function getEmptyPosByItemVo(param1:ItemVo) : int
      {
         var _loc3_:int = 0;
         var _loc2_:Array = new Array(1,2,3,4,5,6);
         _loc3_ = 0;
         while(_loc3_ < param1.featherInfo.length)
         {
            _loc2_.splice(_loc2_.indexOf(param1.featherInfo[_loc3_].pos),1);
            _loc3_++;
         }
         if(_loc2_.length > 0)
         {
            return _loc2_[0];
         }
         return -1;
      }
      
      public function get washItemNum() : int
      {
         var _loc1_:int = 0;
         var _loc2_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(172300001);
         if(_loc2_)
         {
            _loc1_ = _loc2_.count;
         }
         return _loc1_;
      }
      
      public function get freeWashNum() : int
      {
         return int(VipModelManager.getIns().vipVo.feaResetNum - UserModelManager.getIns().getCurretPlayerInfo().resetFeatherNum);
      }
      
      private function checkPrevWingId(param1:Array, param2:int) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            if(param1[_loc4_] == param2)
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function get wingVos() : Vector.<WingVo>
      {
         var _loc9_:int = 0;
         var _loc8_:WingVo = null;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc1_:Boolean = false;
         var _loc5_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:Vector.<WingItemVo> = UserModelManager.getIns().getCurretPlayerInfo().wingListVo.currentList;
         var _loc4_:Vector.<WingVo> = ItemVoManager.getIns().wingVos.concat();
         _loc9_ = 0;
         while(_loc9_ < _loc4_.length)
         {
            _loc8_ = _loc4_[_loc9_];
            _loc6_ = false;
            _loc7_ = false;
            _loc1_ = false;
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc5_];
               if(_loc8_.nextWingId == _loc3_.id)
               {
                  _loc6_ = true;
               }
               if(_loc8_.prevWingId == _loc3_.id)
               {
                  _loc7_ = true;
               }
               if(_loc8_.id == _loc3_.id)
               {
                  _loc1_ = true;
               }
               _loc5_++;
            }
            if(_loc8_.consumeItemId != -1 && _loc6_)
            {
               _loc4_.splice(_loc9_--,1);
            }
            if(_loc8_.consumeItemId == -1 && _loc6_)
            {
               _loc4_.splice(_loc9_--,1);
            }
            if(_loc8_.consumeItemId == -1 && (_loc7_ || !_loc1_))
            {
               _loc4_.splice(_loc9_--,1);
            }
            _loc9_++;
         }
         _loc9_ = 0;
         loop2:
         while(_loc9_ < _loc4_.length)
         {
            _loc8_ = _loc4_[_loc9_];
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc5_];
               if(_loc8_.id == _loc3_.id && _loc3_.status > 0)
               {
                  _loc4_.splice(_loc9_,1);
                  _loc4_.unshift(_loc8_);
                  break loop2;
               }
               _loc5_++;
            }
            _loc9_++;
         }
         return _loc4_;
      }
      
      public function taskIdIsPass(param1:*) : Boolean
      {
         var _loc2_:TaskVo = null;
         var _loc5_:String = null;
         var _loc4_:String = null;
         var _loc3_:Boolean = TaskModelManager.getIns().taskIdIsPass(param1);
         if(_loc3_ == true)
         {
            return true;
         }
         _loc2_ = TaskModelManager.getIns().getTaskVoById(param1);
         _loc5_ = _loc2_.name;
         _loc4_ = _loc2_.taskClass == 0 ? "完成主线任务" : "完成支线任务";
         _loc4_ = _loc4_ + _loc5_ + "后开启";
         CreateComponent.createAutoWarnBar(_loc4_);
         return false;
      }
      
      public function featherAdvance(param1:int, param2:int, param3:Object) : Object
      {
         var attr:String;
         var oldRange:Array;
         var newRange:Array;
         var val:Number;
         var id1:int = param1;
         var id2:int = param2;
         var curfeather:Object = param3;
         var oldFeatherConfig:Object = Unify.vo(id1,"Feather.xml").cloneToObject();
         var newFeatherConfig:Object = Unify.vo(id2,"Feather.xml").cloneToObject();
         var attrMap:Object = {};
         var attributeDetails:Array = newFeatherConfig["attributeDetails"].split(";");
         attributeDetails.map(function(param1:*):*
         {
            attrMap[param1] = 1;
         });
         for(attr in curfeather)
         {
            if(attrMap[attr] && curfeather[attr])
            {
               oldRange = oldFeatherConfig[attr].split(";").map(function(param1:*):*
               {
                  return Number(param1);
               });
               newRange = newFeatherConfig[attr].split(";").map(function(param1:*):*
               {
                  return Number(param1);
               });
               val = (curfeather[attr] - oldRange[0]) * (newRange[1] - newRange[0]) / (oldRange[1] - oldRange[0]) + newRange[0];
               val = Unify.roundFd(val);
               curfeather[attr] = val;
            }
         }
         return curfeather;
      }
      
      public function changeColor(param1:String, param2:String, param3:Number, param4:String = "") : String
      {
         var name:String = param1;
         var zwName:String = param2;
         var value:Number = param3;
         var per:String = param4;
         var setValue:* = function(param1:*):String
         {
            return (param1 >= 1 ? param1 : Unify.round(param1 * 100)) + per;
         };
         var html:String = "";
         var vo:QualityColorVo = ItemVoManager.getIns().getQualityColorVoByName(name);
         if(value >= vo.v1 && value < vo.v2)
         {
            html = TipsManager.white(zwName + setValue(value));
         }
         else if(value >= vo.v2 && value < vo.v3)
         {
            html = TipsManager.green(zwName + setValue(value));
         }
         else if(value >= vo.v3 && value < vo.v4)
         {
            html = TipsManager.bule(zwName + setValue(value));
         }
         else if(value >= vo.v4 && value < vo.v5)
         {
            html = TipsManager.purple(zwName + setValue(value));
         }
         else if(value >= vo.v5 && value < vo.v6)
         {
            html = TipsManager.yellow(zwName + setValue(value));
         }
         else if(value >= vo.v6 && value < vo.v7)
         {
            html = TipsManager.red(zwName + setValue(value));
         }
         else if(value >= vo.v7)
         {
            html = TipsManager.orange(zwName + setValue(value));
         }
         return html;
      }
      
      public function get hasRed() : Boolean
      {
         var _loc5_:int = 0;
         var _loc4_:WingVo = null;
         var _loc1_:ItemVo = null;
         var _loc3_:Vector.<WingVo> = wingVos;
         var _loc2_:int = int(_loc3_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = _loc3_[_loc5_];
            _loc1_ = Unify.currPlayer.wingListVo.getWingItemVoById(_loc4_.id);
            if(!_loc1_)
            {
               if(Unify.getItemNumById(_loc4_.consumeItemId) >= _loc4_.num)
               {
                  return true;
               }
            }
            _loc5_++;
         }
         return false;
      }
      
      public function set lucky(param1:int) : void
      {
         var _loc2_:int = param1 - Unify.currPlayer.featherLuckyReset;
         if(_loc2_ > 0)
         {
            Unify.alert(0,"强运值+" + _loc2_);
         }
         Unify.currPlayer.featherLuckyReset = param1;
      }
      
      public function get lucky() : int
      {
         return Unify.currPlayer.featherLuckyReset;
      }
   }
}

