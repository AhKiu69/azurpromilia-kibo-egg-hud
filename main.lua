local mod={manages_status=true}
local classes,ui,eggs,elapsed,scan_elapsed,range,scan_summary,last_message,last_error,last_map_error,egg_templates
local world_ids,world_scan_elapsed,sprite_scene
local hidden_reason
local pet_icons,pet_rows,pet_catalog,spawn_styles,pet_index_ready
local scan_interval=0.9
local world_scan_interval=2.7
local draw_interval=1/60
local default_icon='UI/Icon/MapNode/tex_icon_mapnode_kiboegg.png'
local element_names={
  ['水']=true,['火']=true,['暗']=true,['冰']=true,['风']=true,['風']=true,
  ['木']=true,['草']=true,['地']=true,['土']=true,['雷']=true,['光']=true
}
local special_prefixes={
  '奇特','稀有','珍稀','罕见','罕見','特殊','健康','神秘','星彩',
  '闪耀','閃耀','闪光','閃光','恒光','恆光','异色','異色'
}
local quality_colors={
  [0]={0.67,0.71,0.76},
  [1]={0.94,0.95,0.96},
  [2]={0.48,0.93,0.58},
  [3]={0.42,0.77,1},
  [4]={0.78,0.58,1},
  [5]={1,0.77,0.30},
  [6]={1,0.47,0.42}
}
-- Original 24×28 egg artwork. Kept inline so the HUD does not need an asset loader.
local egg_png=[[
iVBORw0KGgoAAAANSUhEUgAAABgAAAAcCAYAAAB75n/uAAAFHUlEQVR42pVW3WscVRQ/987Mzk52
Z7PZzX5lk92NtppG0X6YNqXSh2pb6IPQlmCLWFDwtdii/4APChahFKnSVqEKftCX4ov4IFS0VaIP
CS3VgnQTarS7mc1OMrPzcWfmHh/c3WzM5qMH5mG495zzOx+/c48AG4sAAAgAMDo6GlVVVanX627z
jG6kTDZxjslM/gDl/E2XecMAXArL4dsA8Hm1+vc3nffgEYQ00YmpVO6dWG+/LUo9fnag0BgcGjap
GPajaoKn0vlPIJGIbRLsqrRAOp3/MKr2YbI/o128+LF5/37ZL5fL/tWrnzUe3zIyH1ZUTKfz3wJA
qAmIbNp4JjP4dliJ4cjI09Xbt+94iIiWZWGj0UBExLm5ueDAC4fmBVHBTDZ/uVN3PaEAAPl86dmo
mrAG8qWFqalpDxFR0zTUdR11XUdN05AxhnNzc3znrj1aWIlhNls4vpETAgC0WCyGk/25m1IoYn/x
5VcWIuL8vIaLi4srPk3TkHOOt279zHrjqaW+RHommRwaaIKka6Ymmx06K0oKvvb6G3VExFqttsp4
pxNExHffe3+JCDLPZAcvrRUFAQDS21voSySzZaUntvTTzZuMc46+76Nt26jr+ioHuq5jo9HAcrnM
B/KlBTXWv5TIFkY70007yaRE8CXDMIoHD77oP7drlxQEAQiCALIsA6WroyaEgOu6UCqVyIkTE4LZ
MKIiwKnOtm1pcQCAwOPHEbl/6tVXFFmWVxiilAIidnXieR6cPPlyjxqN2h5zjxSLxXDLZqsgPJMp
lhzH3lsoFKzx8T2yZVlAyHJbI+KK/3bbUQqWZcFTo6Pi9h3bmWVZTzo+7G0yW2hXXBRhp2Vb8f37
n4dcLkccxwHGGAAAMMYgCII1ezsIAlAUBQ4fOigy5kqU8/FWgLQ1Q7zAP8I5kvHxcbGVb8/zwDRN
cBynK/rONHHOYffuMSkUCjHG/MPNGgR0Of/+VkUJ+9u2jUhBELSLyjnfkPqUUnBdFx4bLonJZNJj
PhtKJLaoAIAUAGBiYkJwPSYnk0koFgoCY2xdxN0i8H0f0ukULRSGCGOulEiA3CoyTk5OqoAkIwiC
JwiUdOuWjQQRgVJKJEkKACHuODzTblNEJC0kj4K8WyQd+ss8aDQUXxBoYNs2mKaJ3Ui1mTpYlo1L
SwZSKvAgCLw2D2q1e4YkSnd1fVF+WKkGoijCo6QJEUEQBNB1nT+sVCRJkmZDIZjpJBpIkviL67rS
jRs/uKIortv3a/Fg8tff3PlqNRyWQ9Ozs7NOi2j8PxTkuqpGa1cufxqUZ2a4qqrg+/6GxjnnIEkS
mKYJ589fcEOhkEeI+HXXUZ3K5D+S5AgePTahWZaFjuOgpmlYr9dXTNPlh6eGhmEgIuKZs2/pgqiw
VHrg+24bBwEAGomkM6l07g8qyOzo0YnagwcPAkRE13XRMIy2ccMw0LZtRESs1+v89OkzOqGy0Z/K
1ePx9DMdS8Pq5zIWS+xOpfP3pFCEl4a3Lpw794ExPT3NHlYqgWma2Gg0sFqt8rt3f/cuXb5ibt8x
VhPEsNffn6skEqlj/0dPujjhkUgk3ROJX3Ac+4hhmmpfPO5mMmmWSqWAEAK12gJUKhWpVluQFSXs
RnqiP/q+f7Zer9xppjtYb/FqFz6bHRxDAieZw3Ywjz3h+74CACiIoi+J4v2wHJ7iFK7P//PXdx21
DDaz2ZHm1550hUJhmBASB5DA83xr376xP69duxasdb8l/wJxU9AOIBnQQQAAAABJRU5ErkJggg==
]]

local function log(ctx,message)
  if ctx.setting('debug_log',false) then ctx.log('egg_hud '..message) end
end

local function xyz(g,vector)
  return g.get(vector,'x'),g.get(vector,'y'),g.get(vector,'z')
end

local function vec2(g,x,y)
  return g.new(classes.Vector2,{'System.Single','System.Single'},x,y)
end

local function color(g,r,green,b,a)
  return g.new(classes.Color,{'System.Single','System.Single','System.Single','System.Single'},r,green,b,a)
end

local function active(g,game_object,value)
  g.invoke(game_object,'SetActive',{'System.Boolean'},value)
end

local function destroy(g,object)
  g.invoke(classes.Object,'Destroy',{'UnityEngine.Object'},object)
end

local function object_alive(g,object)
  return object~=nil and g.invoke(classes.Object,'op_Implicit',{'UnityEngine.Object'},object)
end

local function sprite_alive(g,sprite)
  return object_alive(g,sprite) and object_alive(g,g.invoke(sprite,'get_texture',{}))
end

local function load_classes(g)
  local result={world=g.find('Lens.Gameplay.Modules.Azur','AzurWorld')}
  local types={
    GameObject='UnityEngine', Object='UnityEngine', Camera='UnityEngine',
    Canvas='UnityEngine', RectTransform='UnityEngine', Font='UnityEngine', Screen='UnityEngine',
    Vector2='UnityEngine', Color='UnityEngine', Resources='UnityEngine', Text='UnityEngine.UI',
    Outline='UnityEngine.UI', Image='UnityEngine.UI', Texture2D='UnityEngine', Sprite='UnityEngine', Rect='UnityEngine',
    HideFlags='UnityEngine', UIManager='Azur.Gameplay.UI',
    BlackMaskManager='Lens.Gameplay.UI.BlackMask',
    ImageConversion='UnityEngine', Convert='System'
  }
  assert(result.world,'AzurWorld unavailable')
  for name,namespace in pairs(types) do
    result[name]=assert(g.find(namespace,name),namespace..'.'..name..' unavailable')
  end
  local object_type=assert(g.find('Lens.Gameplay.Modules.Azur','EWorldObjectType'),'world object kind unavailable')
  result.egg_kind=assert(g.get(object_type,'KiboEgg'),'egg kind unavailable')
  local world_type=assert(g.find('Azur.Gameplay.World.Proxy','EWorldType'),'world types unavailable')
  result.open_world=assert(g.get(world_type,'World'),'open-world type unavailable')
  local ui_group=assert(g.find('Azur.Gameplay','EUIGroup'),'UI groups unavailable')
  result.stack=assert(g.get(ui_group,'Stack'),'UI stack unavailable')
  result.keep_asset=g.get(result.HideFlags,'DontUnloadUnusedAsset')
  result.LImage=g.find('Lens.Framework.UI','LImage')
  result.SpawnerTable=g.find('Azur.Gameplay.Table','TDWorldSpawnerTable')
  return result
end

local function display_context(g)
  local proxy=g.invoke(classes.world,'get_proxyCenter',{})
  local world=g.invoke(classes.world,'get_Instance',{})
  if not proxy or not world or not g.invoke(world,'get_inGame',{}) or
      not g.invoke(proxy,'get_worldStarted',{}) then
    return nil,'loading'
  end
  if g.invoke(proxy,'get_curWorldType',{})~=classes.open_world then
    return nil,'outside_world'
  end
  local service=g.invoke(classes.world,'get_service',{})
  local map=service and g.get(service,'map')
  local mask=g.invoke(classes.BlackMaskManager,'get_Instance',{})
  if not map or not g.invoke(service,'get_inScene',{}) or not g.invoke(map,'get_IsScenePrepared',{}) or
      (mask and g.invoke(mask,'get_IsAnyShowing',{})) then
    return nil,'loading'
  end
  local page=g.invoke(classes.UIManager,'GetShowedTopPage',{'Azur.Gameplay.EUIGroup'},classes.stack)
  if not page or tostring(g.typeof(page))~='Lens.Gameplay.UI.PageMainCity' then
    return nil,'other_page'
  end
  local scene_id=g.invoke(world,'get_CurWorldId',{})
  if not scene_id or scene_id<=0 then return nil,'loading' end
  return scene_id
end

local function index_egg_templates(g)
  local egg_table=assert(g.find('Azur.Gameplay.Table','TDPetEggTable'),'egg item table unavailable')
  local instance=g.invoke(egg_table,'GetInstance',{'System.Boolean'},false)
  local rows=g.invoke(instance,'GetKeysEnumerator',{})
  local index,element_icons={},{}
  while g.invoke(rows,'MoveNext',{}) do
    local key=g.invoke(rows,'get_Current',{})
    local row=g.invoke(egg_table,'GetData',{'System.Int32'},key)
    local world_item=g.invoke(row,'get_worldItemId',{})
    if world_item>0 then
      local rarity=g.invoke(row,'get_rarity',{})
      if not quality_colors[rarity] then rarity=0 end
      local element=g.invoke(row,'get_element',{})
      local files=g.invoke(row,'get_eggImg',{})
      local icon=files and g.invoke(files,'get_Length',{})>0 and g.invoke(files,'GetValue',{'System.Int32'},0) or nil
      if type(icon)~='string' or not icon:match('^UI/Icon/PetEgg/') then icon=nil end
      local previous=index[world_item]
      if not previous then
        index[world_item]={quality=rarity,element=element,icon=icon}
      else
        if previous.quality~=rarity then previous.quality=0 end
        if previous.element~=element then previous.element=0 end
        if previous.icon~=icon then previous.icon=nil end
      end
      if element>0 and icon then
        local current=element_icons[element]
        if not current or rarity<current.quality or (rarity==current.quality and icon<current.icon) then
          element_icons[element]={quality=rarity,icon=icon}
        end
      end
    end
  end
  for _,entry in pairs(index) do
    local alternate=element_icons[entry.element]
    entry.icon=entry.element>0 and (entry.icon or (alternate and alternate.icon)) or nil
  end
  return index
end

local function read_pet_icons(g)
  if not pet_rows then
    pet_catalog=assert(g.find('Azur.Gameplay.Table','TDPetTable'),'pet catalog unavailable')
    local catalog=g.invoke(pet_catalog,'GetInstance',{'System.Boolean'},false)
    pet_rows=g.invoke(catalog,'GetKeysEnumerator',{})
  end
  for _=1,32 do
    if not g.invoke(pet_rows,'MoveNext',{}) then
      pet_rows,pet_catalog=nil,nil
      return true
    end
    local id=g.invoke(pet_rows,'get_Current',{})
    local row=g.invoke(pet_catalog,'GetData',{'System.Int32'},id)
    local localized=g.invoke(row,'get_name',{})
    local name=localized and g.invoke(localized,'ToString',{})
    if name and name~='' then
      local sprites=g.invoke(row,'get_petIcon',{})
      local icon=sprites and g.invoke(sprites,'get_Length',{})>0 and g.invoke(sprites,'GetValue',{'System.Int32'},0)
      if type(icon)=='string' and icon:match('^UI/Icon/Pet/') then
        local previous=pet_icons[name]
        if previous==nil then pet_icons[name]=icon
        elseif previous~=icon then pet_icons[name]=false end
      end
    end
  end
  return false
end

local function spawn_style(g,world_item)
  if not world_item or world_item<=0 or not classes.SpawnerTable then return end
  local style=spawn_styles[world_item]
  if not style then
    style={special=false}
    spawn_styles[world_item]=style
    local row=g.invoke(classes.SpawnerTable,'GetData',{'System.Int32'},world_item)
    local label=g.invoke(row,'get_id',{})==world_item and g.invoke(row,'get_name',{})
    local name=label and g.invoke(label,'ToString',{}) or ''
    local prefix=name:match('^%s*(.-)奇波蛋') or ''
    for _,word in ipairs(special_prefixes) do
      if prefix:sub(1,#word)==word then
        style.special=true
        break
      end
    end
    local suffix=name:match('奇波蛋%s*%-%s*(.+)') or name:match('奇波蛋%s*－%s*(.+)') or name:match('奇波蛋%s*—%s*(.+)')
    if suffix then
      local note=math.min(suffix:find('(',1,true) or #suffix+1,suffix:find('（',1,true) or #suffix+1)
      suffix=suffix:sub(1,note-1):match('^%s*(.-)%s*$')
      local without_egg=suffix:match('^(.-)的蛋$') or suffix:match('^(.-)蛋$') or suffix
      local possible_element=without_egg:gsub('属性$',''):gsub('屬性$','')
      if not element_names[possible_element] then
        style.suffix,style.without_egg=suffix,without_egg
      end
    end
  end
  if pet_index_ready and style.suffix and style.portrait==nil then
    local portrait=pet_icons[style.suffix]
    if portrait==nil then portrait=pet_icons[style.without_egg] end
    style.portrait=portrait or false
  end
  return style
end

local function create_overlay(g)
  local root=g.new(classes.GameObject,{'System.String'},'AzurLua_KiboEggHUD')
  ui={root=root,markers={},assets={},pending={},visible=false}
  active(g,root,false)
  local canvas=g.invoke(root,'AddComponent',{'System.Type'},g.reflection_type(classes.Canvas))
  g.invoke(canvas,'set_renderMode',{'UnityEngine.RenderMode'},0)
  g.invoke(canvas,'set_sortingOrder',{'System.Int32'},29800)
  g.invoke(classes.Object,'DontDestroyOnLoad',{'UnityEngine.Object'},root)
  ui.transform=g.invoke(root,'get_transform',{})
  local ok,font=pcall(g.invoke,classes.Font,'CreateDynamicFontFromOSFont',{'System.String','System.Int32'},'Microsoft YaHei',16)
  if ok and font then
    ui.font=font
    ui.owns_font=true
  else
    ui.font=assert(g.invoke(classes.Resources,'GetBuiltinResource',{'System.Type','System.String'},g.reflection_type(classes.Font),'LegacyRuntime.ttf'),'UI font unavailable')
  end
  ui.text_type=g.reflection_type(classes.Text)
  ui.rect_type=g.reflection_type(classes.RectTransform)
  ui.outline_type=g.reflection_type(classes.Outline)
  ui.image_type=g.reflection_type(classes.Image)
  ui.loader_type=classes.LImage and g.reflection_type(classes.LImage)
  ui.icon_texture=g.new(classes.Texture2D,{'System.Int32','System.Int32','UnityEngine.TextureFormat','System.Boolean'},24,28,4,false)
  local pixels=g.invoke(classes.Convert,'FromBase64String',{'System.String'},egg_png)
  assert(g.invoke(classes.ImageConversion,'LoadImage',{'UnityEngine.Texture2D','System.Byte[]','System.Boolean'},ui.icon_texture,pixels,true),'egg icon failed to load')
  ui.center=vec2(g,0.5,0.5)
  ui.left=vec2(g,0,0.5)
  local bounds=g.new(classes.Rect,{'System.Single','System.Single','System.Single','System.Single'},0,0,24,28)
  ui.fallback_sprite=g.invoke(classes.Sprite,'Create',{'UnityEngine.Texture2D','UnityEngine.Rect','UnityEngine.Vector2'},ui.icon_texture,bounds,ui.center)
  g.invoke(ui.icon_texture,'set_hideFlags',{'UnityEngine.HideFlags'},classes.keep_asset)
  g.invoke(ui.fallback_sprite,'set_hideFlags',{'UnityEngine.HideFlags'},classes.keep_asset)
  if ui.owns_font then g.invoke(ui.font,'set_hideFlags',{'UnityEngine.HideFlags'},classes.keep_asset) end
  ui.transparent=color(g,1,1,1,0)
  ui.white=color(g,1,1,1,1)
  ui.icon_poll=0
  ui.quality_colors={}
  for quality,rgb in pairs(quality_colors) do
    ui.quality_colors[quality]=color(g,rgb[1],rgb[2],rgb[3],1)
  end
  ui.outline_color=color(g,0.08,0.05,0.02,0.95)
  ui.outline_distance=vec2(g,1,-1)
  ui.highlight_outline=color(g,0.61,0.34,0.96,0.98)
  ui.highlight_distance=vec2(g,1.15,-1.15)
  ui.ready=true
end

local function request_sprite(g,path)
  local existing=ui.assets[path]
  if existing then return existing.sprite end
  local entry={}
  ui.assets[path]=entry
  if not ui.loader_type then return end
  local object=g.new(classes.GameObject,{'System.String'},'KiboEggSpriteSource')
  entry.object=object
  local transform=g.invoke(object,'get_transform',{})
  g.invoke(transform,'SetParent',{'UnityEngine.Transform','System.Boolean'},ui.transform,false)
  local loader=g.invoke(object,'AddComponent',{'System.Type'},ui.loader_type)
  g.invoke(loader,'set_raycastTarget',{'System.Boolean'},false)
  g.invoke(loader,'set_color',{'UnityEngine.Color'},ui.transparent)
  local ok=pcall(g.invoke,loader,'LoadSprite',{'System.String','System.Boolean','Azur.Gameplay.UI.ELImageLoadType','System.Action'},path,true,2,nil)
  if ok then
    entry.loader=loader
    entry.polls=0
    ui.pending[path]=entry
  end
end

local function refresh_sprites(g)
  ui.icon_poll=ui.icon_poll+1
  if ui.icon_poll<6 then return end
  ui.icon_poll=0
  for path,entry in pairs(ui.pending) do
    local sprite=g.invoke(entry.loader,'get_sprite',{})
    entry.polls=entry.polls+1
    if sprite_alive(g,sprite) then
      entry.sprite=sprite
      ui.pending[path]=nil
    elseif entry.polls>=40 then
      ui.pending[path]=nil
    end
  end
end

local function release_sprite_loader(g,path,entry)
  ui.assets[path],ui.pending[path]=nil,nil
  if object_alive(g,entry.object) then destroy(g,entry.object) end
end

local function refresh_scene_assets(ctx,g,scene_id)
  local changed=sprite_scene~=scene_id
  sprite_scene=scene_id
  if not ui then return end
  local discarded=0
  for path,entry in pairs(ui.assets) do
    if changed or (entry.sprite and not sprite_alive(g,entry.sprite)) then
      release_sprite_loader(g,path,entry)
      discarded=discarded+1
    end
  end
  if discarded>0 then
    log(ctx,('atlas_refresh reason=%s scene=%s assets=%d'):format(
      changed and 'scene_changed' or 'sprite_unloaded',tostring(scene_id),discarded))
  end
end

local function create_marker(g)
  local object=g.new(classes.GameObject,{'System.String'},'KiboEggMarker')
  local image_object
  local ok,marker=pcall(function()
    local text=g.invoke(object,'AddComponent',{'System.Type'},ui.text_type)
    local rect=g.invoke(object,'GetComponent',{'System.Type'},ui.rect_type)
    g.invoke(rect,'SetParent',{'UnityEngine.Transform','System.Boolean'},ui.transform,false)
    g.invoke(rect,'set_anchorMin',{'UnityEngine.Vector2'},ui.center)
    g.invoke(rect,'set_anchorMax',{'UnityEngine.Vector2'},ui.center)
    g.invoke(text,'set_font',{'UnityEngine.Font'},ui.font)
    g.invoke(text,'set_alignment',{'UnityEngine.TextAnchor'},3)
    g.invoke(text,'set_raycastTarget',{'System.Boolean'},false)
    local outline=g.invoke(object,'AddComponent',{'System.Type'},ui.outline_type)
    g.invoke(outline,'set_effectColor',{'UnityEngine.Color'},ui.outline_color)
    g.invoke(outline,'set_effectDistance',{'UnityEngine.Vector2'},ui.outline_distance)
    image_object=g.new(classes.GameObject,{'System.String'},'KiboEggIcon')
    local icon=g.invoke(image_object,'AddComponent',{'System.Type'},ui.image_type)
    local icon_rect=g.invoke(image_object,'GetComponent',{'System.Type'},ui.rect_type)
    g.invoke(icon_rect,'SetParent',{'UnityEngine.Transform','System.Boolean'},rect,false)
    g.invoke(icon_rect,'set_anchorMin',{'UnityEngine.Vector2'},ui.left)
    g.invoke(icon_rect,'set_anchorMax',{'UnityEngine.Vector2'},ui.left)
    g.invoke(icon,'set_preserveAspect',{'System.Boolean'},true)
    g.invoke(icon,'set_raycastTarget',{'System.Boolean'},false)
    return {object=object,text=text,rect=rect,icon=icon,icon_rect=icon_rect,outline=outline,highlight=false,visible=true}
  end)
  if not ok then
    if image_object then destroy(g,image_object) end
    destroy(g,object)
    error(marker)
  end
  return marker
end

local function hide_overlay(g)
  if ui and ui.visible then
    active(g,ui.root,false)
    ui.visible=false
  end
end

local hidden_status={
  loading={'loading','等待大世界就绪，已隐藏蛋图标'},
  outside_world={'active','当前场景已隐藏蛋图标'},
  other_page={'active','已打开其他界面，蛋图标已隐藏'},
}

local function suspend_display(ctx,g,reason)
  hide_overlay(g)
  if reason==hidden_reason then return end
  hidden_reason=reason
  scan_elapsed,last_message=scan_interval,nil
  if reason~='other_page' then
    eggs,scan_summary={},nil
    world_ids,world_scan_elapsed={},world_scan_interval
    refresh_scene_assets(ctx,g,nil)
  end
  log(ctx,'hidden reason='..reason)
  local status=hidden_status[reason]
  ctx.report(status[1],status[2])
end

local function discard_overlay(g)
  if not ui then return end
  local old=ui
  ui=nil
  if old.root then destroy(g,old.root) end
  if old.fallback_sprite then destroy(g,old.fallback_sprite) end
  if old.icon_texture then destroy(g,old.icon_texture) end
  if old.owns_font then destroy(g,old.font) end
end

local function add_target(g,found,seen,id,position,source,world_item)
  local target=seen[id]
  if not position or (target and source~='world_unit') then return false end
  local x,y,z=xyz(g,position)
  if x~=x or y~=y or z~=z or math.abs(x)==math.huge or math.abs(y)==math.huge or math.abs(z)==math.huge then return false end
  if not target then
    target={id=id}
    seen[id]=target
    found[#found+1]=target
  end
  local template=egg_templates[world_item]
  local style=spawn_style(g,world_item)
  target.position,target.x,target.y,target.z,target.source=position,x,y,z,source
  if template or not target.quality then
    target.quality=template and template.quality or 0
  end
  target.icon=(style and style.portrait) or (template and template.icon) or target.icon or default_icon
  target.highlight=(style and style.special) or target.highlight or false
  return true
end

local function add_map_list(g,map,ids,scene_id,config_table,found,seen,source)
  if not ids then return end
  for index=0,g.invoke(ids,'get_Count',{})-1 do
    local id=g.invoke(ids,'get_Item',{'System.Int32'},index)
    if not seen[id] then
      local data=g.invoke(map,'GetServerData',{'System.Int32'},id)
      if data and g.get(data,'active') and not g.get(data,'complete') then
        local position,world_item
        local dynamic=g.invoke(map,'GetDynamicData',{'System.Int32'},id)
        if dynamic and g.get(dynamic,'worldMapId')==id then
          world_item=g.get(dynamic,'spawnerId')
          position=g.get(dynamic,'pos')
        elseif config_table then
          local cfg=g.invoke(config_table,'GetData',{'System.Int32','System.Int32'},id,scene_id)
          if cfg and g.invoke(cfg,'get_id',{})==id then
            world_item=g.invoke(cfg,'get_spawnerId',{})
            position=g.invoke(cfg,'get_Position',{})
          end
        end
        if g.get(data,'hasBornPositionSet') then
          position=g.get(data,'bornPosition')
        end
        add_target(g,found,seen,id,position,source,world_item)
      end
    end
  end
end

local function add_map_eggs(g,found,seen,scene_id)
  local scene=g.invoke(classes.world,'get_service',{})
  local map=assert(g.get(scene,'map'),'map data unavailable')
  if not g.invoke(map,'get_IsScenePrepared',{}) then return 0 end
  local config_table=g.find('Azur.Gameplay.Table','TDWorldmapTable')
  local type_sig={'Lens.Gameplay.Modules.Azur.EWorldObjectType'}
  local static_ids=g.invoke(map,'GetObjectsIdByType',type_sig,classes.egg_kind)
  add_map_list(g,map,static_ids,scene_id,config_table,found,seen,'map_static')
  local count=#found
  local dynamic_ids=g.invoke(map,'GetObjectsIdByTypeFromRebornPos',type_sig,classes.egg_kind)
  add_map_list(g,map,dynamic_ids,scene_id,nil,found,seen,'map_dynamic')
  return #found-count
end

local function scan_eggs(ctx,g,scene_id)
  range=math.max(50,math.min(50000,math.floor(ctx.setting('range_m',5000))))
  if sprite_scene~=scene_id then
    world_ids,world_scan_elapsed={},world_scan_interval
  end
  refresh_scene_assets(ctx,g,scene_id)
  local manager=assert(g.invoke(classes.world,'get_WorldMapMgr',{}),'world map manager unavailable')
  local units=assert(g.get(manager,'m_AllWorldMapUnits'),'world object list unavailable')
  local found,seen,loaded,world_count={},{},0,0
  local map_ok,result=pcall(add_map_eggs,g,found,seen,scene_id)
  if not map_ok and result~=last_map_error then log(ctx,'map_scan_failed: '..tostring(result)) end
  last_map_error=not map_ok and result or nil
  if world_scan_elapsed>=world_scan_interval then
    world_scan_elapsed=0
    local values=g.invoke(units,'get_Values',{})
    local iterator=g.invoke(values,'GetEnumerator',{})
    local ids={}
    while g.invoke(iterator,'MoveNext',{}) do
      local unit=g.invoke(iterator,'get_Current',{})
      local ok,kind=pcall(g.get,unit,'ObjectType')
      if ok and kind==classes.egg_kind then
        ids[#ids+1]=g.invoke(unit,'get_WorldMapId',{})
      end
    end
    world_ids=ids
  end
  local int={'System.Int32'}
  local function use_world_unit(id)
    if not g.invoke(units,'ContainsKey',int,id) then return end
    local unit=g.invoke(units,'get_Item',int,id)
    local ok,kind=pcall(g.get,unit,'ObjectType')
    if not ok or kind~=classes.egg_kind then return end
    loaded=loaded+1
    if g.invoke(unit,'get_LogicActive',{}) and
      add_target(g,found,seen,id,g.invoke(unit,'get_logicPosition',{}),'world_unit',g.invoke(unit,'get_SpawnerId',{})) then
      world_count=world_count+1
    end
  end
  for _,target in ipairs(found) do use_world_unit(target.id) end
  for _,id in ipairs(world_ids) do
    if not seen[id] then use_world_unit(id) end
  end
  table.sort(found,function(a,b) return a.id<b.id end)
  eggs=found
  scan_summary=('loaded=%d world_active=%d map_only=%d dynamic=%s range_m=%d'):format(
    loaded,world_count,#eggs-world_count,map_ok and result or 'unknown',range)
end

local function marker_position(g,camera,position,width,height,scale)
  local projected=g.invoke(camera,'WorldToViewportPoint',{'UnityEngine.Vector3'},position)
  local x,y,z=xyz(g,projected)
  x,y=(x-0.5)*width,(y-0.5)*height
  if x~=x or y~=y or math.abs(x)==math.huge or math.abs(y)==math.huge then return end
  local max_x=math.max(1,width/2-180*scale)
  local max_y=math.max(1,height/2-48*scale)
  if z>0 and math.abs(x)<=max_x and math.abs(y)<=max_y then return x,math.min(y+22*scale,max_y),'' end
  if z<=0 then x,y=-x,-y end
  if math.abs(x)+math.abs(y)<0.001 then y=-1 end
  local shrink=math.max(math.abs(x)/max_x,math.abs(y)/max_y)
  local arrow
  if math.abs(x)/max_x>=math.abs(y)/max_y then arrow=x<0 and '← ' or '→ '
  else arrow=y<0 and '↓ ' or '↑ ' end
  return x/shrink,y/shrink,arrow
end

local function separate_labels(placed,x,y,height,scale)
  local limit=math.max(1,height/2-48*scale)
  local gap=21*scale
  for _,offset in ipairs({0,1,-1,2,-2,3,-3,4,-4}) do
    local candidate=math.max(-limit,math.min(limit,y+offset*gap))
    local clear=true
    for _,point in ipairs(placed) do
      if math.abs(point.x-x)<86*scale and math.abs(point.y-candidate)<gap-0.1 then
        clear=false
        break
      end
    end
    if clear then y=candidate; break end
  end
  placed[#placed+1]={x=x,y=y}
  return y
end

local function draw_marker(g,marker,x,y,scale,label,quality,icon_path,highlight)
  if not marker.visible then
    active(g,marker.object,true)
    marker.visible=true
  end
  if marker.scale~=scale then
    g.invoke(marker.rect,'set_sizeDelta',{'UnityEngine.Vector2'},vec2(g,70*scale,25*scale))
    g.invoke(marker.icon_rect,'set_sizeDelta',{'UnityEngine.Vector2'},vec2(g,20*scale,20*scale))
    g.invoke(marker.icon_rect,'set_anchoredPosition',{'UnityEngine.Vector2'},vec2(g,-12*scale,0))
    g.invoke(marker.text,'set_fontSize',{'System.Int32'},math.floor(15*scale+0.5))
    marker.scale=scale
  end
  if marker.label~=label then
    g.invoke(marker.text,'set_text',{'System.String'},label)
    marker.label=label
  end
  local native=request_sprite(g,icon_path)
  if not native and icon_path~=default_icon then native=request_sprite(g,default_icon) end
  local sprite=native or ui.fallback_sprite
  local tint=ui.quality_colors[quality]
  if sprite~=marker.sprite then
    g.invoke(marker.icon,'set_sprite',{'UnityEngine.Sprite'},sprite)
    marker.sprite=sprite
  end
  local icon_color=native and ui.white or tint
  if icon_color~=marker.icon_color then
    g.invoke(marker.icon,'set_color',{'UnityEngine.Color'},icon_color)
    marker.icon_color=icon_color
  end
  if marker.quality~=quality then
    g.invoke(marker.text,'set_color',{'UnityEngine.Color'},tint)
    marker.quality=quality
  end
  if marker.highlight~=highlight then
    g.invoke(marker.outline,'set_effectColor',{'UnityEngine.Color'},highlight and ui.highlight_outline or ui.outline_color)
    g.invoke(marker.outline,'set_effectDistance',{'UnityEngine.Vector2'},highlight and ui.highlight_distance or ui.outline_distance)
    marker.highlight=highlight
  end
  x,y=math.floor(x+0.5),math.floor(y+0.5)
  if marker.x~=x or marker.y~=y then
    g.invoke(marker.rect,'set_anchoredPosition',{'UnityEngine.Vector2'},vec2(g,x,y))
    marker.x,marker.y=x,y
  end
end

local function draw(ctx,g)
  local visible,known,portraits,highlighted,nearest,nearest_m=0,0,0,0,nil,nil
  if ui and next(ui.pending) then refresh_sprites(g) end
  if #eggs>0 then
    local camera=assert(g.invoke(classes.Camera,'get_main',{}),'main camera unavailable')
    local player_mgr=g.invoke(classes.world,'get_playerMgr',{})
    local player=g.invoke(player_mgr,'get_myPlayerData',{})
    local px,py,pz=xyz(g,g.invoke(player,'get_mainControlPosition',{}))
    local width=g.invoke(classes.Screen,'get_width',{})
    local height=g.invoke(classes.Screen,'get_height',{})
    local scale=math.max(0.75,math.min(1.75,height/1080))
    local placed={}
    for _,egg in ipairs(eggs) do
      local dx,dy,dz=egg.x-px,egg.y-py,egg.z-pz
      local distance_sq=dx*dx+dy*dy+dz*dz
      if distance_sq<=range*range then
        local x,y,arrow=marker_position(g,camera,egg.position,width,height,scale)
        if x then
          if not ui then create_overlay(g) end
          visible=visible+1
          local marker=ui.markers[visible]
          if not marker then
            marker=create_marker(g)
            ui.markers[visible]=marker
          end
          local meters=math.floor(math.sqrt(distance_sq)+0.5)
          if not nearest_m or meters<nearest_m then nearest,nearest_m=egg,meters end
          local label=arrow..meters..'m'
          if egg.quality~=0 then known=known+1 end
          if egg.icon:match('^UI/Icon/Pet/') then portraits=portraits+1 end
          if egg.highlight then highlighted=highlighted+1 end
          y=separate_labels(placed,x,y,height,scale)
          draw_marker(g,marker,x,y,scale,label,egg.quality,egg.icon,egg.highlight)
        end
      end
    end
  end
  if ui then
    for i=visible+1,#ui.markers do
      local marker=ui.markers[i]
      if marker.visible then
        active(g,marker.object,false)
        marker.visible=false
      end
    end
    if visible>0 and not ui.visible then
      active(g,ui.root,true)
      ui.visible=true
    elseif visible==0 then
      hide_overlay(g)
    end
  end
  local message=('%s displayed=%d quality_known=%d quality_unknown=%d species_icons=%d highlighted=%d'):format(
    scan_summary,visible,known,visible-known,portraits,highlighted)
  if message~=last_message then
    last_message=message
    local nearest_info=nearest and (' nearest_m=%d source=%s rarity=%d'):format(nearest_m,nearest.source,nearest.quality) or ''
    log(ctx,message..nearest_info)
    ctx.report('active',('已读取 %d 个可拾取的蛋，正在显示 %d 个（范围 %d 米）'):format(#eggs,visible,range))
  end
end

function mod.on_start(ctx)
  classes,ui,last_message,last_error,last_map_error,egg_templates=nil,nil,nil,nil,nil,{}
  eggs,scan_summary,hidden_reason={},nil,nil
  world_ids,world_scan_elapsed,sprite_scene={},world_scan_interval,nil
  pet_icons,pet_rows,pet_catalog,spawn_styles,pet_index_ready={},nil,nil,{},false
  elapsed,scan_elapsed=0,scan_interval
  suspend_display(ctx,ctx.game,'loading')
end

function mod.on_tick(ctx,dt)
  elapsed=elapsed+math.min(dt,0.1)
  scan_elapsed=scan_elapsed+math.min(dt,scan_interval)
  world_scan_elapsed=world_scan_elapsed+math.min(dt,scan_interval)
  if elapsed<draw_interval then return end
  elapsed=elapsed%draw_interval
  local g=ctx.game
  local ok,err=pcall(function()
    if not classes then
      if not ctx.world_ready() then return end
      classes=load_classes(g)
      local indexed,result=pcall(index_egg_templates,g)
      if indexed then egg_templates=result
      else log(ctx,'template_index_unavailable: '..tostring(result)) end
    end
    local scene_id,reason=display_context(g)
    if not scene_id then
      suspend_display(ctx,g,reason)
      return
    end
    if scan_elapsed>=scan_interval or sprite_scene~=scene_id then
      if not ctx.world_ready() then
        suspend_display(ctx,g,'loading')
        return
      end
      scan_elapsed=0
      scan_eggs(ctx,g,scene_id)
      if hidden_reason then
        hidden_reason=nil
        log(ctx,'resumed scene='..tostring(scene_id))
      end
    end
    if scan_summary then
      if not pet_index_ready then
        local indexed,finished=pcall(read_pet_icons,g)
        if indexed then
          pet_index_ready=finished
          if finished then scan_elapsed=scan_interval end
        else
          pet_icons,pet_rows,pet_catalog,pet_index_ready={},nil,nil,true
          log(ctx,'species_index_unavailable: '..tostring(finished))
        end
      end
      draw(ctx,g)
    end
  end)
  if not ok then
    if err~=last_error then
      last_error=err
      log(ctx,'failed: '..tostring(err))
      ctx.report('loading','奇波蛋提示暂不可用')
    end
    if ui and not ui.ready then pcall(discard_overlay,g) else pcall(hide_overlay,g) end
    eggs,scan_summary,last_message={},nil,nil
  elseif scan_summary then
    last_error=nil
  end
end

function mod.on_stop(ctx)
  discard_overlay(ctx.game)
  eggs,world_ids,scan_summary={},{},nil
  log(ctx,'stopped')
  return true
end

return mod
