ML  = Mikhailovsky_Ilya_ML_NLP_CV_RU.pdf
ML_DOWNLOAD = Ilya_Mikhailovsky_Resume.pdf
ML_EN = Ilya_Mikhailovskiy_Resume_EN.pdf
ML_EN_LEGACY = Ilya_Mikhailovsky_Resume_EN.pdf
AI = Ilya_Mikhailovsky_Applied_AI_Product_Engineer.pdf
BE  = Mikhailovsky_Ilya_Python_Backend_CV_RU.pdf

all: $(ML_DOWNLOAD) $(AI) $(ML_EN_LEGACY) $(BE)

$(ML_DOWNLOAD): $(ML)
	cp $< $@

$(AI): src/cv-applied-ai.tex src/cv.tex
$(ML): src/cv.tex

$(ML) $(AI):
	xelatex -interaction=nonstopmode -halt-on-error -jobname=$(basename $@) $<
	xelatex -interaction=nonstopmode -halt-on-error -jobname=$(basename $@) $<
	@rm -f $(addprefix $(basename $@).,aux log out)

$(ML_EN_LEGACY): $(ML_EN)
	cp $< $@

$(ML_EN): src/cv-en.tex
	xelatex -interaction=nonstopmode -halt-on-error -jobname=$(basename $@) $<
	xelatex -interaction=nonstopmode -halt-on-error -jobname=$(basename $@) $<
	@rm -f $(addprefix $(basename $@).,aux log out)

$(BE): src/cv-backend.tex
	xelatex -interaction=nonstopmode -halt-on-error -jobname=$(basename $(BE)) src/cv-backend.tex
	xelatex -interaction=nonstopmode -halt-on-error -jobname=$(basename $(BE)) src/cv-backend.tex
	@rm -f $(addprefix $(basename $@).,aux log out)

clean:
	rm -f *.aux *.log *.out $(ML) $(AI) $(ML_DOWNLOAD) $(ML_EN) $(ML_EN_LEGACY) $(BE)

.PHONY: all clean
