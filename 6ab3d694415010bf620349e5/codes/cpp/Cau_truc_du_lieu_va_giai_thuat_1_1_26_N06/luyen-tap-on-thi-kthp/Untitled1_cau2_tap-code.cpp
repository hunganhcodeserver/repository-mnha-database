#include <bits/stdc++.h>
using namespace std;

//cay tong quat

template <class T> class Node{
    public:
        T elem;
        Node *left, *right; // FIX: thong nhat left, right
        vector<Node<T>*> child;
        Node(T x){
            elem = x;
            left = right = nullptr;
        }
        
		Node<T>* find(Node* H, T x){
			if(H == nullptr) return nullptr;
			if(H->elem == x) return H;
			for(Node* c : H->child){
				Node* p = find(c, x);
				if(p != nullptr) return p;
			}
			return nullptr;
		}
		
		void preOrder(Node*H){
			if(H == nullptr) return;
			cout << H->elem << " ";
			for(Node* c : H->child){
				preOrder(c);
			}
		}
		
		int high(Node*H){
			if(H == nullptr) return -1;
			int h = 0;
			for(Node* c : H->child){
				h = max(h, 1 + high(c));
			}
			return h;
		}
		
		int k = 0, h = 0;
		void high(Node*H){
			if(H == nullptr) return;
			if(k > h) h = k;
			for(Node*p : H->child){
				k++;
				high(p);
				k--;
			}
		}
		
		int count(Node*H, T x){
			if(H == nullptr) return 0;
			int cnt = 0;
			if(H->elem == x) cnt = 1;
			for(Node<T>* c : H->child){
				cnt += count(c, x);
			}
			return cnt;
		}
		
		int dem = 0;
		void count(Node*H, T x){
			if(H == nullptr) return;
			if(H->elem == x) dem++;
			for(Node<T>* c : H->child){
				count(c, x);
			}
		}
		
		//chen (nhi phan BST)
		Node*insert(Node*H, T x){
			if(H == nullptr) return new Node<T>(x);
			if(x < H->elem) H->left = insert(H->left, x);
			else if(x > H->elem) H->right = insert(H->right, x);
			return H;
		}
		//tim max trong BST
		T*max(Node*p){
			while(p->right != nullptr){
				p = p->right;
			}
			return &(p->elem);
		}
};

template <class T> class Tree{
	Node<T>*root;
	public:
		Tree(){ root = nullptr;}
		Node<T>*getRoot() {
			return root;
		}
};

template <class T> class BinaryTree{
	Node<T>* root;
	Node<T>* xoa(Node<T>*H, T x){
		if(H == nullptr) return nullptr;
		if(x < H->elem) H->left = xoa(H->left, x);
		else if(x > H->elem) H->right = xoa(H->right, x);
		else if(H->left == nullptr){
			Node<T>*t = H->right;
			delete H;
			return t;
		}
		else if(H->right == nullptr){
			Node<T>*t = H-left;
			delete H;
			return t;
		}
		else{
			Node<T>*m = right;
			while(m->left) m = m->left;
			H->elem = m->elem;
			H->right = xoa(H->right, m->elem);
		}
		return H;
	}
	void erase(T x){
		root = xoa(root, x);
	}
}
		
	}
	public:
		//goc - trai - phai
		void preOrder(Node<T>* p){
			if(p == nullptr) return ;
			cout << p->elem << " ";
			preOrder(p->left);
			preOrder(p->right);
		}
		
		//trai - goc - phai
		void inOrder(Node<T>* p){
			if(p == nullptr) return ;
			inOrder(p->left);
			cout << p->elem << " ";
			inOrder(p->right);
		}
		
		//trai - phai - goc
		void postOrder(Node<T>* p){
			if(p == nullptr) return;
			postOrder(p->left);
			postOrder(p->right);
			cout << p->elem << " ";
		}
}


//=================1726aeef61477ee608877550b1903f9c.jpeg=================
template <class T> class Node{
	public:
		T elem;
		Node *left, *right;
		vector<Node<T>*> child;
		Node(T x){
			elem = x;
			left = right = nullptr;
		}
		Node<T>*find(Node<T>*H, T x){
			if(H == nullptr) return nullptr;
			if(H->elem == x) return H;
			for(Node *c : H->child){
				Node* p = find(c, x);
				if(p != nullptr) return p;
			}
			return nullptr;
		}
		void insert(Node<T>*H, T x, Node<T>*p){
			//them Node p vao cay H la con cua 
			//1 Node co gia tri x (co the su dung ham find o tren)
		    Node<T>* q = find(H, x);
		    if (q == nullptr) return;
		    q->child.insert(q->child.end(), p);
		}
};