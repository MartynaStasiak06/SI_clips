import json 
import clips
import sys
from pathlib import Path

if getattr(sys,"frozen",False):
    folder=Path(sys.executable).parent
else:
    folder=Path(__file__).resolve().parent.parent

class Wnioskowanie:
    def __init__(self,plik_json=folder/"zasoby"/"eng.json"):
        self.env=clips.Environment()
        with open(plik_json,encoding='UTF-8') as zasob:
            self.zasoby=json.load(zasob)
        for plik in sorted((folder/"baza_wiedzy").glob("*.clp")):
            self.env.load(plik.as_posix())

        self.reset()

    def reset(self):
        self.env.reset()
        self.env.run()

    def pobierzui(self):
        return self.zasoby.get("ui",{})

    def pobierz_stan(self):
        for fakt in self.env.facts():
            if fakt.template.name=="wniosek":
                elementy=[]
                for x in fakt:
                    elementy.append(str(x))
                kod=elementy[0]
                nazwa=self.zasoby["species"].get(kod,kod)
                cechy=[]
                for x in elementy[1:]:
                    cechy.append(self.zasoby["traits"][x])
                return {"typ":"wniosek","tekst":nazwa,"cechy":cechy}

        for fakt in self.env.facts():
            if fakt.template.name=="pytanie":
                elementy=[]
                for x in fakt:
                    elementy.append(str(x))
                    
                id_pytania=elementy[0]
                kody_op=elementy[1:]
#                print(id_pytania,kody_op)
                    
                json_pyt=self.zasoby["questions"][id_pytania]
                opcje=[]
                for kod in kody_op:
                    tekst_op=json_pyt["options"].get(kod,kod)
                    opcje.append({"id":kod,"tekst":tekst_op})

                return {
                    "typ":"pytanie",
                    "id": id_pytania,
                    "tekst":json_pyt["text"],
                    "opcje":opcje,
                        }
        return{"typ":"blad","tekst":self.zasoby["ui"]["no_question"]}

    def odpowiedz(self,id_pytania,id_opcji):
        for fakt in list(self.env.facts()):
            if fakt.template.name=="pytanie":
                fakt.retract()
        self.env.assert_string(f"(odpowiedz {id_pytania} {id_opcji})")
        self.env.run()