import tkinter as tk

class gui:
    def __init__(self,mecha):
        self.mecha=mecha 
        self.okno=tk.Tk()
        self.sciezka=[]
        ui=self.mecha.pobierzui()
        self.okno.title(ui.get("title"))
        self.okno.geometry("900x800")
        self.okno.configure(bg="thistle1")
        tk.Label(self.okno,text=ui.get("title",""),font=("Georgia",23,"bold"),bg="thistle3",fg="MediumPurple4").pack(side="top", fill="x")
        tk.Label(self.okno,text=ui.get("subtitle",""),bg="thistle3",fg="MediumPurple4").pack(side="top",fill="x")
        self.ramka=tk.Frame(self.okno, bg="LavenderBlush")
        self.ramka.pack(fill="both",expand=True,padx=40,pady=30)
        
        self.refresh_()

    def refresh_(self):
        for element in self.ramka.winfo_children():
            element.destroy()

        stan=self.mecha.pobierz_stan()
        self.ui=self.mecha.pobierzui()
        if stan["typ"]=="pytanie":
            tk.Label(self.ramka,text=stan["tekst"],font=("Segoe UI",15,"bold"), bg="LavenderBlush",fg="MediumPurple4").pack(side="top", pady=(0,20))
            for opcja in stan["opcje"]:
                tk.Button(self.ramka,text=opcja["tekst"],font=("Segoe UI",13),width=50,pady=10,bg="thistle2",fg="MediumPurple4",cursor="hand2",relief="solid",
                          command=lambda q=stan["id"],o=opcja["id"],t=opcja["tekst"]:self.wybierz(q,o,t),).pack(side="top", pady=6)

        elif stan["typ"]=="wniosek":
            tk.Label(self.ramka,text=self.ui["result"],font=("Segoe UI",15,"bold"),bg="LavenderBlush",fg="thistle4").pack(side="top", pady=(0,20))
            tk.Label(self.ramka,text=stan["tekst"],font=("Georgia",18,"bold"), fg="MediumPurple4",bg="LavenderBlush").pack(side="top", pady=(0,25))
            if stan["cechy"]:
                tk.Label(self.ramka,text=", ".join(stan["cechy"]),font=("Georgia",15,"bold"), fg="MediumPurple4",bg="LavenderBlush").pack(side="top")
            tk.Button(self.ramka,text=self.ui["restart"],font=("Segoe UI",12),width=35,pady=8,bg="thistle2",fg="MediumPurple4",cursor="hand2",relief="solid",
                       command=self.restart).pack(side="bottom", pady=10)

        else:
            tk.Label(self.ramka,text=stan["tekst"],font=("Segoe UI",12,"bold"),bg="LavenderBlush", fg="maroon4").pack(side="top", pady=20)


        if self.sciezka:
            tk.Label(self.ramka,text=self.ui["choices"]  + self.ui["add"].join(self.sciezka),font=("Segoe UI", 13),bg="LavenderBlush",fg="MediumPurple4").pack(side="bottom")

    def wybierz(self,id_pytania,id_opcji,tekst_opcji):
        self.mecha.odpowiedz(id_pytania,id_opcji)
        self.sciezka.append(tekst_opcji)
        self.refresh_()

    def restart(self):
        self.sciezka.clear()
        self.mecha.reset()
        self.refresh_()

    def uruchom(self):
        self.okno.mainloop()