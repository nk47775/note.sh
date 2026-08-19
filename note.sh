#!/bin/bash
FILE="notes.txt"
G="\e[32m"; R="\e[31m"; C="\e[36m"; N="\e[0m"

while true; do
  clear
  echo -e "${C}=== 📝 प्रो नोट मैनेजर ===${N}"
  echo "1. नया नोट लिखें"
  echo "2. सभी नोट्स पढ़ें"
  echo "3. नोट खोजें (Search)"
  echo "4. सभी डिलीट करें"
  echo "5. बाहर निकलें"
  read -p "विकल्प चुनें (1-5): " opt

  case $opt in
    1) read -p "अपना नोट लिखें: " note
       echo "[$(date '+%d-%m-%Y %H:%M')] $note" >> $FILE
       echo -e "${G}✅ नोट सेव हो गया!${N}" ;;
    2) echo -e "${C}--- आपके नोट्स ---${N}"
       cat $FILE 2>/dev/null || echo -e "${R}कोई नोट नहीं मिला।${N}" ;;
    3) read -p "क्या खोजना है?: " word
       grep -i "$word" $FILE || echo -e "${R}कुछ नहीं मिला।${N}" ;;
    4) rm -f $FILE; echo -e "${R}🗑️ सभी नोट्स डिलीट हो गए!${N}" ;;
    5) exit ;;
    *) echo -e "${R}❌ गलत विकल्प!${N}" ;;
  esac
  read -p "वापस जाने के लिए Enter दबाएं..."
done
