NAME = cub3d
MLX_DIR = minilibx-linux
MLX = $(MLX_DIR)/libmlx.a
INCLUDE = -Iinclude -I$(MLX_DIR)
LINKING = -L$(MLIX_DIR) -lmlx -lm -lX11 -lXext
CC = cc -Wall -Wextra -Werror $(INCLUDE) 
CCDEBUG = $(CC) -g3

SRC_DIR = src
SRC_FILES = main.c

SRC = $(addprefix $(SRC_DIR)/, $(SRC_FILES))

OBJ_DIR = obj
OBJ_FILES = $(SRC_FILES:.c=.o)

OBJ = $(addprefix $(OBJ_DIR)/, $(OBJ_FILES))

all: $(NAME)

$(NAME): $(MLX) $(OBJ)
	$(CC) -o $@ $^ $(LINKING)

$(MLX):
	$(MAKE) -C $(MLX_DIR)

$(OBJ): | $(OBJ_DIR)

$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	$(CC) -c $< -o $@

debug: fclean
	$(MAKE) CC="$(CCDEBUG)" all

clean:
	rm -rf $(OBJ_DIR)

fclean: clean
	rm -rf $(NAME)

re: fclean all

.PHONY: all debug clean fclean re
