ArrayList<StrokePoint> strokeData;
int currentStrokeId = -1;//0始まりにするため

import codeanticode.tablet.*;
Tablet tablet;

int currentNow_sheet = -1;//デフォルト-1設定ミスらんように

void setup(){
  size(2000, 1000, P2D);
  surface.setTitle("筆記画面");
  background(0);
  frameRate(1000);
  strokeData = new ArrayList<StrokePoint>();
  tablet = new Tablet(this);
  stroke(200); strokeWeight(30);
  drawGuideLineHorizontal(100, 250, 550);//500);// 横線
}

int r_x = 1100; int r_y = 0; int r = 100; int[] col = {255, 255, 255};

void draw(){
  //background(0);//背景削除
  
  if(mousePressed){//現在描画中のを描画・記録する
    if(strokeData.size() == 0 || 
        strokeData.get(strokeData.size()-1).x != mouseX || 
        strokeData.get(strokeData.size()-1).y != mouseY)
    {//x,y座標どっちかが変化している時のみ、筆圧データを取得する
      float p = tablet.getPressure();
      println("筆圧:" + p);
      stroke(col[0], col[1], col[2]); strokeWeight(30);//線の色・太さ
      line(pmouseX, pmouseY, mouseX, mouseY);
      strokeData.add(new StrokePoint(mouseX, mouseY, p, millis(), currentStrokeId, currentNow_sheet));
      println(mouseX, mouseY, millis(), currentStrokeId, currentNow_sheet);
    }
  }
}

void mousePressed(){//マウスが押されたらstrokeIdが増える
  currentStrokeId++;
}

void mouseReleased()
{
  //画面の初期化
  background(0);
  stroke(200); strokeWeight(30);
  drawGuideLineHorizontal(100, 250, 550);// 横線
}


class StrokePoint{
  float x, y;
  float pressure;
  int time;
  int strokeId;
  int now_sheet;
  
  StrokePoint(float x, float y, float pressure, int time, int strokeId, int now_sheet){
    this.x = x;
    this.y = y;
    this.pressure = pressure;
    this.time = time;
    this.strokeId = strokeId;
    this.now_sheet = now_sheet;
  }
}


void drawGuideLineHorizontal(float y, float xStart, float xEnd){// 横線
  line(xStart, y, xEnd, y);
  stroke(255, 0, 0);strokeWeight(1);
  float xlength = xEnd - xStart;
  line(xStart+(xlength/2), y-15,xStart+(xlength/2), y+15);
  //println(xStart+xlength/2);
  
  int plus = 30;
  line(xStart+plus, y-15, xStart+plus, y+15);
  line(xEnd-plus, y-15, xEnd-plus, y+15);
}


void saveStrokeData() {
  String[] lines = new String[strokeData.size() + 1];
  lines[0] = "strokeId,x,y,pressure,time,now_sheet";

  for (int i = 0; i < strokeData.size(); i++) {
    StrokePoint pt = strokeData.get(i);
    lines[i + 1] = pt.strokeId + "," + pt.x + "," + pt.y + "," + pt.pressure + "," + pt.time + "," + pt.now_sheet;
  }

  String filename = "stroke_data_" + year() + "_" + month() + "_" + day() + "_" + hour() + "_" + minute() + "_" + second() + ".csv";
  saveStrings(filename, lines);
  println("データ保存完了: " + filename);
}


void keyPressed() {
  if (key == 's' || key == 'S'){
    saveStrokeData();
  }
  if (key == '0'){
    currentNow_sheet = 0;//05;
  }  
  if (key == '1'){
    currentNow_sheet = 10;//10;
  }
  if (key == '2'){
    currentNow_sheet = 15;
  }
  if (key == '3'){
    currentNow_sheet = 20;
  }
  if (key == '4'){
    currentNow_sheet = 25;
  }
  if (key == '5'){
    currentNow_sheet = 0;
  }
  if (key == '6'){
    currentNow_sheet = 0;
  }
println(currentNow_sheet);
}
