with Ada.Containers.Vectors;

package Noki is

   subtype WWChar_T is Wide_Wide_Character;  -- Unicode characters (less verbose)

   type U8_T is mod 2 ** 8 with Size => 8;   -- 0-255, wraps on overflow

   type Color_T is record                    -- RGB color structure
      R, G, B : U8_T;
   end record with Size => 32;

   subtype Bold_T is Boolean;                -- Semantic clarity over raw Boolean

   type Pixel_T is record
   FC : Color_T;         -- Foreground Color
   BC : Color_T;         -- Background Color
   C  : WWChar_T;        -- Character
   B  : Bold_T := False; -- Bold (default False)
   end record;
   
   Deep_Navy     : Color_T := (13, 2, 33);
   Hot_Tangerine : Color_T := (255, 122, 24);
   Acid_Lime     : Color_T := (201, 255, 0);
   Neon_Pink     : Color_T := (255, 102, 209);

   CSI : constant String := Character'Val (16#1B#) & '[';
   function Clear_Screen return String is (CSI & "2J" & CSI & "H");


   procedure Log (S : String);

   type Cmd_T is (Enter, Quit, Undefined);

   protected type Input_Cmd_T is
      procedure Set (Cmd : Cmd_T);
      function Get return Cmd_T;
      procedure Reset;
   private
      Local_Cmd : Cmd_T := Undefined;
   end Input_Cmd_T;

   Input_Cmd : Input_Cmd_T;
   
   task type Input_Task_T;

   subtype WWStr_T is Wide_Wide_String;
   
   function "+" (P : Pixel_T) return WWStr_T;

   procedure Draw (P : Pixel_T);

   package Pixels_N_Vecs is new
      Ada.Containers.Vectors
         (Index_Type => Natural,
          Element_Type => Pixel_T);

   use Pixels_N_Vecs;

   subtype Pixels_n_T is Pixels_N_Vecs.Vector;

   package Pixels_NxM_Vecs is new
      Ada.Containers.Vectors
         (Index_Type   => Natural,
          Element_Type => Pixels_N_T);
   
   use Pixels_NxM_Vecs;
   
   subtype Pixels_NxM_T is Pixels_NxM_Vecs.Vector;

   subtype Texture_T is Pixels_NxM_T;

   Black     : Color_T := (0, 0, 0);
   Empty_Pix : Pixel_T := (Black, Black, ' ', False);

   procedure Render (T : Texture_T);

end Noki;