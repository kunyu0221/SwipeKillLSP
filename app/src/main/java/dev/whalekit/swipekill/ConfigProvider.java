package dev.whalekit.swipekill;
import android.content.*;import android.database.*;import android.net.Uri;import android.os.*;
public class ConfigProvider extends ContentProvider {
 public boolean onCreate(){return true;} public Bundle call(String method,String arg,Bundle extras){Context c=getContext(); Bundle b=new Bundle(); if(c==null)return b; if("config".equals(method)){b.putStringArrayList("apps",new java.util.ArrayList<>(c.getSharedPreferences(MainActivity.PREF,0).getStringSet(MainActivity.APPS,java.util.Collections.emptySet())));b.putString("procs",c.getSharedPreferences(MainActivity.PREF,0).getString(MainActivity.PROCS,""));} return b;}
 public Cursor query(Uri u,String[]p,String s,String[]a,String o){return null;} public String getType(Uri u){return null;} public Uri insert(Uri u,ContentValues v){return null;} public int delete(Uri u,String s,String[]a){return 0;} public int update(Uri u,ContentValues v,String s,String[]a){return 0;}
}
