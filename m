Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741150;
	b=3/fmKMs6ij405S2ZFWX6rLGDKgbuY8+4uAPKxW0OsFhillfgDjKIAXM7FamNWEJB6WiT
	 CoNIbopoFtg0gJ+J52GPifIKkQFDCV09ZDwCreG9h5K6sWMtWGpuEbZR92ViBX8bZaF0i
	 e6xkTpRTAU3FDjzIakTkNRKmoVlS7HSpurXdoBVTrbx4YJyNfLQNVE+yHKakmxcdrPZ9S
	 10q9bFJLhyv+aVMzUsR1L2VrFG+PJbi22/jdqRSkyuzZOKdzoV3Zw00viwR/hxOaJZWc4
	 vsadEsKnYBusqkeac+0xtPDyoPpoas5Usgw7VZ3+1Q2nj0VloK0DEbLFJUoZO6Mgbzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741150;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uNlpzyaPdhF2e3HcyWU3cx3+15DyHnklsTKUxKZVQfA=;
	b=ECzqCzHw/vEgTh9LHfUwFJiVILHg2mVjvywbgnFgYQHb89XUtFNV/bOYXrQbDJf/iFvf
	 9MiYidGiRcZjLdPV34fykvnVJRrtq7s4aJUI5WjbsXpXPKRZPoNL7W7OQGlarlNQ9WgX5
	 sf71Khh4bYykAycLHTCd5WOgjmt56nK7usCCQs236AIz7mBdOPymC3wQ4RM7VifJ+aR0q
	 mhNNZx6Z7BUEBZ7GbRR3UCSb2ji8LR/SX883OV+8YofJAw3KYGmqP6G3qDqKzGexNrnAU
	 RstBLPx5AQ1U/KAHL9ifYY/WdJsfGfPXm/F4AdjOuhLey/KPpIJYiN+tGGua7GHeJyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg7yTYSA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2A823606A33F;
	Tue,  8 Dec 2026 14:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg7yTYSA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4EAD11F00A14;
	Tue,  8 Dec 2026 14:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741150;
	bh=uNlpzyaPdhF2e3HcyWU3cx3+15DyHnklsTKUxKZVQfA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fg7yTYSA5AuHUoqB1uXKE2wRXWSmFJbjB+fAApfkmOFunsaoRdcFCqXw77KBi5LWA
	 WPHkXZTswmbJG5FtvCUy/Kvo3Y6wIE/EW7vbWw31aQPJW/hESFhndAn+TprcNsquKp
	 a6FgWvJnMGTNQt6If9LBSV1z46VjsFIvphsowkt5MTHAJ2+hrin5S87dig+cKsSPTS
	 NUHTNbQnbY9rWnWqMC7IkaQxi9C3F8QdTeQVidAmWGWO2FKa2gJV4uwhP+l0h5hb/f
	 W81fD43FtaaYOXfm4i1QqogHczHGC0Qsuzcv6EfOsH4shva+oU4nyOIl5Dx9ZVJ9kV
	 LWpJd8h9+NF3w==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v12 10/30] nsproxy: Expose create_new_namespaces()
Date: Tue,  8 Dec 2026 16:44:40 +0200
Message-ID: <20261208144501.1176622-11-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

create_new_namespaces() is currently static to kernel/nsproxy.c,
preventing callers outside kernel/nsproxy.c from constructing a child
nsproxy without mutating a task.

Expose create_new_namespaces() in <linux/nsproxy.h> so runfd()
can allocate a detached namespace set from current.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/nsproxy.h |  4 ++++
 kernel/nsproxy.c        | 24 +++++++++++++++++-------
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/include/linux/nsproxy.h b/include/linux/nsproxy.h
index dc2447f5f092..d611c40cb4ce 100644
--- a/include/linux/nsproxy.h
+++ b/include/linux/nsproxy.h
@@ -12,6 +12,7 @@ struct ipc_namespace;
 struct pid_namespace;
 struct cgroup_namespace;
 struct fs_struct;
+struct user_namespace;
 
 /*
  * A structure to contain pointers to all per-process
@@ -92,6 +93,9 @@ static inline struct cred *nsset_cred(struct nsset *set)
  *
  */
 
+struct nsproxy *create_new_namespaces(u64 flags, struct task_struct *tsk,
+				      struct user_namespace *user_ns,
+				      struct fs_struct *new_fs);
 int copy_namespaces(u64 flags, struct task_struct *tsk);
 void switch_cred_namespaces(const struct cred *old, const struct cred *new);
 void exit_nsproxy_namespaces(struct task_struct *tsk);
diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 2dcf105e8ee2..8e6f08f85050 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -80,14 +80,24 @@ void deactivate_nsproxy(struct nsproxy *ns)
 	nsproxy_free(ns);
 }
 
-/*
- * Create new nsproxy and all of its the associated namespaces.
- * Return the newly created nsproxy.  Do not attach this to the task,
- * leave it to the caller to do proper locking and attach it to task.
+/**
+ * create_new_namespaces - create a detached namespace proxy
+ * @flags: 64-bit clone flags selecting which namespaces to create
+ * @tsk: current or an unpublished child being created by current
+ * @user_ns: owning user namespace for newly created namespaces
+ * @new_fs: private filesystem state to update for a new mount namespace,
+ *          or NULL to skip the update
+ *
+ * The caller validates the clone flags and checks permission to create the
+ * requested namespaces. The returned proxy is not attached to @tsk and holds
+ * passive namespace references. Release it with nsproxy_free() unless it has
+ * been activated, after which put_nsproxy() releases it.
+ *
+ * Return: The new namespace proxy or an ERR_PTR() on failure.
  */
-static struct nsproxy *create_new_namespaces(u64 flags,
-	struct task_struct *tsk, struct user_namespace *user_ns,
-	struct fs_struct *new_fs)
+struct nsproxy *create_new_namespaces(u64 flags, struct task_struct *tsk,
+				      struct user_namespace *user_ns,
+				      struct fs_struct *new_fs)
 {
 	struct nsproxy *new_nsp;
 	int err;
-- 
2.47.3

