Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741123;
	b=WvwEAfMmqiMFfoDtnyKu/eRj2W/epk41bPDRuLlmUVQr6CpyJ8yVtVQUyW4Zbz6BqjAb
	 3J5EePMQ+anY7mx915mMoLSC5PmnIU6Gno66P8MkCY1ODDfvEzVEMqDPksHp8ZeWGrxWY
	 jctqbTdN254QKfGOa+yhu62b96W6AA+TGIoCvZtxbmqkZQoSNIl5HDO+hK/Mbi8Hx9zS7
	 lEBRsN6FnLpNhDFlYYuSzzElny+BIKQqw0PlQSBVUm5RV5R0ezEMPVy25mW16h4H3bAYd
	 XJoqZZtMDGDAD9DUDyobvuOJG/tierRKb9hZKr8PolHZ2sj7Cc/Nu7110mgeo7AWvqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DvcjGI/c31/6L7nJrk5FdxKP71GauyhC8X9v1W01Ck0=;
	b=WL6BsH55A4UnNyxU3V2vIofPfDhyhc7RJfAF6Oe5kwS4U1leGE08zWT5a7kHMQ+czvGD
	 OoSAOlucmjX2QWPl/q1d7kRJn4F1xs36BCPI58eY/Fg3541t/VXTOtw311a1oyrfcxU0M
	 aoyY9OhQc9/P7Ny/X+UaxIZ6QHNbiTtxmFBgJbL6RGkhPK7mgNI068I23ys8hD6+ozUKS
	 IyrH7aFtCEE69FMZVJ62ugPXmod8QboEWthMOnTL0HPJhUzQ6fTP/DP/hgLpd0L6jHA8l
	 CEYiuVmXb1HSbBpAbfL9KAbHYCTzeJTs6U4sWXTsFuMqGBT6JatUC1FiZftGyI6f9cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gr2rwiDz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1792F606A33B;
	Tue,  8 Dec 2026 14:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gr2rwiDz
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 33B3E1F00A07;
	Tue,  8 Dec 2026 14:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741122;
	bh=DvcjGI/c31/6L7nJrk5FdxKP71GauyhC8X9v1W01Ck0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gr2rwiDzW2uO7hmm/EA8Kn7RIdnsf2jGKR0kg7o8vRZ9LWqPp/2OQXZRUtuuWUwqO
	 gQhO5ufceQ9oa6N38M17ucZ8StPnxq8wo8nHfX3b6sIanDSfrSJchxPDknkdxkR/wv
	 Qjt1YA4yOCIXisklj5jxs4sYjHdSe8iCoOVq8fp509m2vHVl8K7v2u2dhvkjXQa8W4
	 UQ7jxrei8OstOv2cq4/kuup7T0dPuh0fqZF5dkJ7rualCpq6T3K2Xk7AAZCTFyQoqE
	 /OeBXMJHSDiWvXSVplao7gj3WawxW2YScyQ2HyZjVuMV3rW9T6thlVhwpaLbejYyVS
	 rFFLDuKSpg27A==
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
Subject: [RFC PATCH v12 03/30] mount: Add mnt_ns_get_root()
Date: Tue,  8 Dec 2026 16:44:33 +0200
Message-ID: <20261208144501.1176622-4-jarkko@kernel.org>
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

Empty mount namespaces created with CLONE_EMPTY_MNTNS start with only an
internal nullfs root mount until a real root filesystem is mounted over
it, and external callers have no helper to resolve the live root path of
an unentered mount namespace.

Add mnt_ns_get_root() to take a reference to the topmost overmount
under mount_lock. Return -ENOENT if the namespace has no live root.
Walking the overmount chain under the lock avoids returning an internal
cover mount during concurrent unmount.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/namespace.c                | 27 +++++++++++++++++++++++++++
 include/linux/mnt_namespace.h |  2 ++
 2 files changed, 29 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 229b9be6d610..a8692ee2724b 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6753,6 +6753,33 @@ static void mntns_put(struct ns_common *ns)
 	put_mnt_ns(to_mnt_ns(ns));
 }
 
+/**
+ * mnt_ns_get_root - get the live root of a mount namespace
+ * @mnt_ns: non-anonymous mount namespace with an active reference held
+ * @root: storage for the referenced root path
+ *
+ * On success the caller must release @root with path_put(). If no filesystem
+ * covers the initial root, clear @root and return -ENOENT.
+ *
+ * Context: Without mount_lock held.
+ * Return: 0 on success or -ENOENT.
+ */
+int mnt_ns_get_root(struct mnt_namespace *mnt_ns, struct path *root)
+{
+	struct mount *mnt;
+
+	guard(mount_locked_reader)();
+	mnt = topmost_overmount(mnt_ns->root);
+	if (mnt == mnt_ns->root) {
+		*root = (struct path){};
+		return -ENOENT;
+	}
+
+	root->mnt = mntget(&mnt->mnt);
+	root->dentry = dget(mnt->mnt.mnt_root);
+	return 0;
+}
+
 static int mntns_install(struct nsset *nsset, struct ns_common *ns)
 {
 	struct nsproxy *nsproxy = nsset->nsproxy;
diff --git a/include/linux/mnt_namespace.h b/include/linux/mnt_namespace.h
index 0acd1089d149..98188d1f7428 100644
--- a/include/linux/mnt_namespace.h
+++ b/include/linux/mnt_namespace.h
@@ -8,6 +8,7 @@
 
 struct mnt_namespace;
 struct fs_struct;
+struct path;
 struct user_namespace;
 struct ns_common;
 
@@ -15,6 +16,7 @@ extern struct mnt_namespace init_mnt_ns;
 
 extern struct mnt_namespace *copy_mnt_ns(u64, struct mnt_namespace *,
 		struct user_namespace *, struct fs_struct *);
+int mnt_ns_get_root(struct mnt_namespace *mnt_ns, struct path *root);
 extern void put_mnt_ns(struct mnt_namespace *ns);
 DEFINE_FREE(put_mnt_ns, struct mnt_namespace *, if (!IS_ERR_OR_NULL(_T)) put_mnt_ns(_T))
 extern struct ns_common *from_mnt_ns(struct mnt_namespace *);
-- 
2.47.3

