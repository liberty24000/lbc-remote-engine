from PIL import Image
im = Image.open('lbc/logo.png').convert('RGBA')
im.save('res/icon.png')
im.save('res/icon.ico', sizes=[(256,256),(128,128),(96,96),(64,64),(48,48),(40,40),(32,32),(24,24),(20,20),(16,16)])
im.resize((32,32), Image.LANCZOS).save('res/tray-icon.ico', sizes=[(32,32)])
for n, s in (('32x32',32),('64x64',64),('128x128',128),('128x128@2x',256)):
    im.resize((s,s), Image.LANCZOS).save('res/%s.png' % n)
im.resize((512,512), Image.LANCZOS).save('res/mac-icon.png')
import os
for dst in ('flutter/assets/logo.png','flutter/assets/icon.png'):
    im.save(dst)   # créés même s'ils n'existent pas : sinon l'icône SVG RustDesk sert de repli
print('icones remplacees')
import shutil
shutil.copyfile('res/icon.ico', 'flutter/windows/runner/resources/app_icon.ico')
