int ttX = 60;
int discordX = 180;
int whatsappX = 300;
int safariX = 420;
int tachimangaX = 540;

Table data;
ArrayList<Observation> observations = new ArrayList<Observation>();
Observation selectedObservation = null;

int calculateLeafSize(int minutes)
{
  int leafSize = (int) map(minutes, 0, 600, 6, 40);
  return leafSize;
}

int getPlantX(String app)
{
    if (app.equals("Tiktok"))
    {
        return ttX;
    }

    if (app.equals("Discord"))
    {
      return discordX;
    }
    
    if (app.equals("Whatsapp"))
    {
      return whatsappX;
    }
    
    if (app.equals("Safari"))
    {
      return safariX;
    }
    
    if (app.equals("Tachimanga"))
    {
      return tachimangaX;
    }
    return -1;
}

void setup()
{
  size(600,600);
  data = loadTable("My Data - Sheet1 (3).csv", "header");
  
  
for (int i = 0; i < data.getRowCount(); i++)
{   
    TableRow row = data.getRow(i);
    String date = row.getString("Date");
    String app = row.getString("App");
    int minutes = row.getInt("Minutes");
    String category = row.getString("Category");
    observations.add(new Observation(date, app, minutes, category));
}

int tiktokCount = 0;
int discordCount = 0;
int whatsappCount = 0;
int safariCount = 0;
int tachimangaCount = 0;

for (int i = 0; i < observations.size(); i++)
{ 
  if (observations.get(i).app.equals("Tiktok"))
  {
    tiktokCount++;
  }
  
  if (observations.get(i).app.equals("Discord"))
  {
    discordCount++;
  }
  
  if (observations.get(i).app.equals("Whatsapp"))
  {
    whatsappCount++;
  }
  
  if (observations.get(i).app.equals("Safari"))
  {
    safariCount++;
  }
  
  if (observations.get(i).app.equals("Tachimanga"))
  {
    tachimangaCount++;
  }
  
  println(observations.get(i).app + ": " + observations.get(i).minutes);
}

println(tiktokCount);
println(discordCount);
println(whatsappCount);
println(safariCount);
println(tachimangaCount);
int totalCount = tiktokCount + discordCount + whatsappCount + safariCount + tachimangaCount;
println("Total counted: " + totalCount);
println("Total observations: " + observations.size());
}

void draw()
{
  int ttLeafIndex = 0;
  int discordLeafIndex = 0;
  int whatsappLeafIndex = 0;
  int safariLeafIndex = 0;
  int tachimangaLeafIndex = 0;
  
  background(225, 240, 250);
  fill(0);
  
  textAlign(CENTER);
  textSize(24);
  text("Screen Time Patterns", 300, 50);
  
  fill(120, 80, 45);
  stroke(120,80,45);
  rect(0, 500, 600, 100);
  
  stroke(40,130,60);
  strokeWeight(3);
  line(ttX, 500, ttX, 90);
  
  fill(194,140,0);
  stroke(194,140,0);
  circle(ttX - 8, 80, 12);
  circle(ttX + 8, 80, 12);
  circle(ttX, 80 - 8, 12);
  circle(ttX, 80 + 8, 12);
  fill(50,21,21);
  stroke(50,21,21);
  circle(ttX, 80, 10);
  
  fill(255);
  textSize(14);
  text("Tiktok", ttX,513);
  
  stroke(40,130,60);
  line(discordX, 500, discordX, 90);
  
  fill(66,109,181);
  stroke(66,109,181);
  circle(discordX - 8, 80, 12);
  circle(discordX + 8, 80, 12);
  circle(discordX, 80 - 8, 12);
  circle(discordX, 80 + 8, 12);
  fill(50,21,21);
  stroke(50,21,21);
  circle(discordX, 80, 10);
  
  fill(255);
  textSize(14);
  text("Discord",discordX,513);
  
  stroke(40,130,60);
  line(whatsappX, 500, whatsappX, 90);
  
  fill(199,61,130);
  stroke(199,61,130);
  circle(whatsappX - 8, 80, 12);
  circle(whatsappX + 8, 80, 12);
  circle(whatsappX, 80 - 8, 12);
  circle(whatsappX, 80 + 8, 12);
  fill(50,21,21);
  stroke(50,21,21);
  circle(whatsappX, 80, 10);
  
  fill(255);
  textSize(14);
  text("Whatsapp",whatsappX,513);
  
  stroke(40,130,60);
  line(safariX, 500, safariX, 90);
  
  fill(217,91,32);
  stroke(217,91,32);
  circle(safariX - 8, 80, 12);
  circle(safariX + 8, 80, 12);
  circle(safariX, 80 - 8, 12);
  circle(safariX, 80 + 8, 12);
  fill(50,21,21);
  stroke(50,21,21);
  circle(safariX, 80, 10);
  
  fill(255);
  textSize(14);
  text("Safari",safariX,513);
  
  stroke(40,130,60);
  line(tachimangaX, 500, tachimangaX, 90);
  
  fill(85,53,140);
  stroke(85,53,140);
  circle(tachimangaX - 8, 80, 12);
  circle(tachimangaX + 8, 80, 12);
  circle(tachimangaX, 80 - 8, 12);
  circle(tachimangaX, 80 + 8, 12);
  fill(50,21,21);
  stroke(50,21,21);
  circle(tachimangaX, 80, 10);
  
  fill(255);
  textSize(14);
  text("Tachimanga", tachimangaX, 513);
  
  fill(255);
  textSize(12);
  text("Each plant represents an app", 300, 540);
  text("Each leaf represents one day's screen time", 300, 560);
  text("Larger leaves represent more minutes", 300, 580);
  
  for (int i = 0; i < observations.size(); i++)
  {
    int leafSize = calculateLeafSize(observations.get(i).minutes);
    float leafHeight = leafSize / 2.0;
    int leafX = getPlantX(observations.get(i).app);

    if (observations.get(i).app.equals("Tiktok"))
    {
        int leafY = 480 - (ttLeafIndex * 20);
        fill(194,140,0);
        noStroke();
        float leafCentreX = 0;
        
        if (ttLeafIndex % 2 == 0)
        {
           leafCentreX = leafX - leafSize / 2.0;
           ellipse(leafCentreX, leafY, leafSize, leafHeight);
        }
    
        else
        {
           leafCentreX = leafX + leafSize / 2.0;
           ellipse(leafCentreX, leafY, leafSize, leafHeight);
        }
        
        float dx = (mouseX - leafCentreX) / (leafSize / 2.0);
        float dy = (mouseY - leafY) / (leafHeight / 2.0);
        
        boolean inside = (dx * dx + dy * dy <= 1);
        
        if(mousePressed && inside)
        {
           selectedObservation = observations.get(i);
        }       
        ttLeafIndex++;    
    }
  
    if (observations.get(i).app.equals("Discord"))
    {
        int leafY = 480 - (discordLeafIndex * 20);
        fill(66,109,181);
        noStroke();
        float leafCentreX = 0;
        if (discordLeafIndex % 2 == 0)
        {
           leafCentreX = leafX - leafSize / 2.0;
           ellipse(leafCentreX, leafY, leafSize, leafHeight);
        }
    
        else
        {
           leafCentreX = leafX + leafSize / 2.0;
           ellipse(leafCentreX, leafY, leafSize, leafHeight);
        }
        
        float dx = (mouseX - leafCentreX) / (leafSize / 2.0);
        float dy = (mouseY - leafY) / (leafHeight / 2.0);
        
        boolean inside = (dx * dx + dy * dy <= 1);
        
        if(mousePressed && inside)
        {
           selectedObservation = observations.get(i);
        }       
        discordLeafIndex++;
    }
    
    
    if (observations.get(i).app.equals("Whatsapp"))
    {
        int leafY = 480 - (whatsappLeafIndex * 20);
        fill(199,61,130);
        noStroke();
        float leafCentreX = 0;
        if (whatsappLeafIndex % 2 == 0)
        {
           leafCentreX = leafX - leafSize / 2.0;
           ellipse(leafCentreX, leafY, leafSize, leafHeight);
        }
    
        else
        {  
           leafCentreX = leafX + leafSize / 2.0;
           ellipse(leafCentreX, leafY, leafSize, leafHeight);
        }
        
        float dx = (mouseX - leafCentreX) / (leafSize / 2.0);
        float dy = (mouseY - leafY) / (leafHeight / 2.0);
        
        boolean inside = (dx * dx + dy * dy <= 1);
        
        if(mousePressed && inside)
        {
           selectedObservation = observations.get(i);
        }             
        whatsappLeafIndex++;
    }
    
    
    if (observations.get(i).app.equals("Safari"))
    {
        int leafY = 480 - (safariLeafIndex * 20);
        fill(217,91,32);
        noStroke();
        float leafCentreX = 0;
        if (safariLeafIndex % 2 == 0)
        {
           leafCentreX = leafX - leafSize / 2.0;
           ellipse(leafCentreX, leafY, leafSize, leafHeight);
        }
    
        else
        {  
           leafCentreX = leafX + leafSize / 2.0;
           ellipse(leafCentreX, leafY, leafSize, leafHeight);
        }
        
        float dx = (mouseX - leafCentreX) / (leafSize / 2.0);
        float dy = (mouseY - leafY) / (leafHeight / 2.0);
        
        boolean inside = (dx * dx + dy * dy <= 1);
        
        if(mousePressed && inside)
        {
           selectedObservation = observations.get(i);
        }   
        
        safariLeafIndex++;
    }
    
    
    if (observations.get(i).app.equals("Tachimanga"))
    {
        int leafY = 480 - (tachimangaLeafIndex * 20);
        fill(85,53,140);
        noStroke();
        float leafCentreX = 0;
        if (tachimangaLeafIndex % 2 == 0)
        {
           leafCentreX = leafX - leafSize / 2.0;
           ellipse(leafCentreX, leafY, leafSize, leafHeight);
        }
    
        else
        { 
           leafCentreX = leafX + leafSize / 2.0;
           ellipse(leafCentreX, leafY, leafSize, leafHeight);
        }
        
        float dx = (mouseX - leafCentreX) / (leafSize / 2.0);
        float dy = (mouseY - leafY) / (leafHeight / 2.0);
        
        boolean inside = (dx * dx + dy * dy <= 1);
        
        if(mousePressed && inside)
        {
           selectedObservation = observations.get(i);
        }   
        
        tachimangaLeafIndex++;       
    }   
  } 
  
  if (selectedObservation != null)
  {
    fill(0);
    textSize(12);
    text(selectedObservation.app + " | " + selectedObservation.date + " | " + selectedObservation.minutes + " minutes ", 300, 65);
  }
}

class Observation
{
   String date;
   String app;
   int minutes;
   String category;
   
   Observation(String observationDate, String appName, int screenMinutes, String appCategory)
   
   {
     date = observationDate;
     app = appName;
     minutes = screenMinutes;
     category = appCategory;
   }
}
