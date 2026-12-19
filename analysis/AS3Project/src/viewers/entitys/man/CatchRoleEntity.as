package viewers.entitys.man
{
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.Bone;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import modules.skywars.RigidBody;
   import viewers.entitys.prefabs.others.SpriteEntity;
   
   public class CatchRoleEntity extends RoleEntity
   {
      
      private var rigid:RigidBody;
      
      private var p:Vector2D;
      
      private var bone:Bone;
      
      private var currColor:int;
      
      private var time_on_catch:int;
      
      private var wq:Bone;
      
      private var wq1:Bone;
      
      public function CatchRoleEntity()
      {
         super();
      }
      
      override public function get canAttack() : Boolean
      {
         return false;
      }
      
      override protected function getWingTexture(param1:int, param2:Sprite) : void
      {
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         p = new Vector2D(this.position.x,this.position.y);
         rigid = new RigidBody("kc",p);
         rigid.addCircleCollider(bone.display.width / 2,0,0);
         rigid.setSensor(true,1,-1);
         rigid.Awake();
         var _loc1_:BodyUserData = rigid.body.userData.data;
         _loc1_.gameObject = this;
         this.randWq();
      }
      
      private function randWq() : void
      {
         this.currColor = MathUtil.randNum(1,3)[0];
         if(_armature)
         {
            wq1 = _armature.getBone("wq1");
            wq = wq1.childArmature.getBone("wq");
            wq.childArmature.animation.gotoAndStop(this.currColor + "",0);
            wq1.childArmature.getBone("1").visible = false;
            wq1.childArmature.getBone("2").visible = false;
            wq1.childArmature.getBone("3").visible = false;
         }
      }
      
      override public function setAssets(param1:Dictionary) : void
      {
         super.setAssets(param1);
         if(_armature)
         {
            bone = _armature.getBone("buzhuo");
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(rigid)
         {
            p.x = this.position.x + this.bone.global.x * this.direction;
            p.y = this.position.y + this.bone.global.y;
            rigid.position = p;
         }
         if(time_on_catch > 0)
         {
            time_on_catch -= param1;
            if(time_on_catch <= 0)
            {
               randWq();
            }
         }
      }
      
      public function ToCatch(param1:Object, param2:SpriteEntity, param3:Number, param4:Number) : void
      {
         if(time_on_catch > 0)
         {
            return;
         }
         SimpleTextLog.getIns().log2("c==this.currColor",param1 == this.currColor,this.currColor);
         if(param1 == this.currColor)
         {
            wq1.childArmature.animation.gotoAndStop("catchSuccess",0);
            wq1.childArmature.animation.gotoAndPlay("catchSuccess");
            wq1.childArmature.getBone(this.currColor + "").visible = true;
            BattleModelManager.getIns().levelInfo.fu = BattleModelManager.getIns().levelInfo.fu + 15;
            this.time_on_catch = param3;
            showTip("buzhuochenggong");
         }
         else
         {
            wq1.childArmature.animation.gotoAndStop("catchFail",0);
            wq1.childArmature.animation.gotoAndPlay("catchFail");
            wq.childArmature.animation.gotoAndStop("4",0);
            this.time_on_catch = param4;
            showTip("buzhuoshibai");
         }
         param2.PlayAni("dead");
      }
      
      private function showTip(param1:String) : void
      {
         EventManager.emit(param1);
      }
   }
}

