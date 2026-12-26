package dragonBones.cache
{
   import dragonBones.objects.DBTransform;
   import flash.geom.Matrix;

   public class FrameCache
   {

      private static const ORIGIN_TRAMSFORM:DBTransform = new DBTransform();

      private static const ORIGIN_MATRIX:Matrix = new Matrix();

      public var globalTransform:DBTransform = new DBTransform();

      public var globalTransformMatrix:Matrix = new Matrix();

      public function FrameCache()
      {
         super();
      }

      public function copy(param1:FrameCache) : void
      {
         this.globalTransform = param1.globalTransform;
         this.globalTransformMatrix = param1.globalTransformMatrix;
      }

      public function clear() : void
      {
         this.globalTransform = ORIGIN_TRAMSFORM;
         this.globalTransformMatrix = ORIGIN_MATRIX;
      }
   }
}
