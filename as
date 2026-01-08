import tkinter as tk
from tkinter import ttk, filedialog, messagebox
from PIL import Image, ImageTk
import os

class MarketEntity:
    def __init__(self, root):
        self.root = root
        self.root.title("Market Sector Selector")
        self.root.geometry("600x600")
        self.root.resizable(True, True)
        self.root.configure(bg="#478bbf")  

        main_frame = tk.Frame(root, bg="#5195d0")  
        main_frame.pack(expand=True, fill=tk.BOTH, padx=15, pady=15)

        tk.Label(main_frame, text="Select Market Sector:", bg="#4778a3", fg='#333').grid(row=0, column=0, sticky="w", pady=5)
        self.sectors = ["Restaurant", "Jewellery Shop", "Consultancy", "Kia", "Samsung", "Gym", "Firstcry"]
        self.sector_var = tk.StringVar()
        self.dropdown = ttk.Combobox(
            main_frame, textvariable=self.sector_var,
            values=self.sectors, state="readonly", width=40  
        )
        self.dropdown.grid(row=1, column=0, sticky="w", pady=3)  

        tk.Label(main_frame, text="Enter Hashtag Captions:", bg='#f0f8ff', fg='#333').grid(row=2, column=0, sticky="w", pady=3)
        self.hashtag_entry = tk.Entry(main_frame, width=50, bg='#ffffff', fg='#333')  
        self.hashtag_entry.grid(row=3, column=0, sticky="w", pady=3)

        tk.Button(main_frame, text="Select Images to Post", command=self.select_images, bg='#4CAF50', fg='white', relief='raised').grid(row=4, column=0, pady=3)

        self.image_label = tk.Label(main_frame, text="Selected Images: None", bg='#f0f8ff', fg='#333')
        self.image_label.grid(row=5, column=0, sticky="w", pady=3)

        tk.Button(main_frame, text="Preview Final Post", command=self.preview_post, bg='#2196F3', fg='white', relief='raised').grid(row=6, column=0, pady=10)

        self.preview_text = tk.Label(main_frame, text="", justify="left", wraplength=450, bg='#f0f8ff', fg='#333')
        self.preview_text.grid(row=7, column=0, sticky="w", pady=3)

        self.image_frame = tk.Frame(main_frame, bg='#f0f8ff')
        self.image_frame.grid(row=8, column=0, pady=10, sticky="w")  

        tk.Button(main_frame, text="Submit Post", command=self.submit_post, bg="#85FF22", fg='white', relief='raised').grid(row=9, column=0, pady=10)

        main_frame.columnconfigure(0, weight=1)

        self.selected_images = []
        self.preview_images = []

    def select_images(self):
        files = filedialog.askopenfilenames(
            title="Select Images",
            filetypes=[("Image files", "*.jpg *.jpeg *.png *.gif *.bmp")]
        )
        if files:
            self.selected_images = list(files)
            names = [os.path.basename(f) for f in files]
            self.image_label.config(text="Selected Images: " + ", ".join(names))

    def preview_post(self):
        for widget in self.image_frame.winfo_children():
            widget.destroy()

        self.preview_images.clear()

        sector = self.sector_var.get()
        hashtags = self.hashtag_entry.get()

        if not sector:
            self.preview_text.config(text="Please select a market sector.")
            return

        text = f"Sector: {sector}\n"
        if hashtags:
            text += f"Hashtags: {hashtags}"

        self.preview_text.config(text=text)

        for img_path in self.selected_images:
            img = Image.open(img_path)
            img.thumbnail((450,450))  
            photo = ImageTk.PhotoImage(img)

            lbl = tk.Label(self.image_frame, image=photo, bg='#f0f8ff')
            lbl.pack(side=tk.LEFT, padx=5)

            self.preview_images.append(photo)  

    def submit_post(self):
        messagebox.showinfo("Submit", "Post submitted successfully!")

root = tk.Tk()
app = MarketEntity(root)
root.mainloop()
