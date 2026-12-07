Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618480;
	b=ksL+zuYFEX5NXyA9cfpgNL4sL+JD4oclWmXyr1vYAcjQMFTuCdsJ4LuypMEDRSutiwEx
	 9HXxEpOJ0HLRfoN02qY9M1ASmoAqjPes2xpyZlsB7H3RUuExvKSV4OQt5UJuIMPUMzyd0
	 eeYYJgFT3WphE6EgLMYnaYp7EC2nk97gGK1xOoBJ+9cdzsW1zaD87UFQ57J08I7byecdG
	 SPIxirutu7wk9GZT+FONiGDT4oVATv3ZeMDGcc282VQtdLuouUb8N03wu+kLw992A6oUb
	 vblIe6bD4sVGL7mci79/rIyb5XV+0knsq1gDpCmvWGDrDFiYbewihEb9iOmBabNevHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OxUbMjyBdiA7NlXc4oJZ1ZkjmrwtdWq/HdWZG5LAEDo=;
	b=pjQjxfrtXgVsC00cG/mAqDMFQODOBxcrxMe9nnNxCCK/U4Oq4eU9q600tFwglYQLix2d
	 7WayuK3bLcDt6t1eH3JjAQao7eyzmHEBD8nJa4WmJH5A0Tq5ooAEojmlJdA/hlvv/Rnuk
	 OJ0ZEOhWe0ZWdojirgvj40HUff11LYXNoOiQObrpHWiH6zNQzxIgINk3pJsysDHHWtNwo
	 rZtQtEteBYSKnomr0wT6mB4VmZ2HtRA0QTbO7UDrfGwKd7NG1BLlcT6aCsUiNhd5uOFKa
	 kxZzKn+95ybjlTK30yJ5z90LN1Rvl3BWJEGUDiKvr42DTn6JZEhYWrcdyZUTBcazwFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ot/AO43M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D83F5606A690;
	Mon,  7 Dec 2026 04:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ot/AO43M
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BDBAE1F00A3F;
	Mon,  7 Dec 2026 04:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618480;
	bh=OxUbMjyBdiA7NlXc4oJZ1ZkjmrwtdWq/HdWZG5LAEDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ot/AO43MOl0X2qyX/vm7+YgJ5BkBaYDjq6b0w91olhZ+uabi92j/hdS67RiQQ6vaR
	 7lMO00sr5OlN+wstF3c5dmYGB6AvcLVYzsfYEATnQQzzcHyAUSUTUY43LR0DGMa/EO
	 2tT8PDcAr9tOPKGncivEf7tAhTeXrzCcG0+zpQyeaZBY9GNFsGuNsVS0mqkFgKCB48
	 MgpnDNFFXAN3ufm+cuioGGw+OdonpG7d20JeNfaZWxwBhqaSa6DEfYztrSqjJZE1VD
	 J70QjjsbjKfngY2qwlzFNW0TPVF9e/ctz/yeUm834s7y1f+wkFzgHcd7DCSR7jiGwr
	 VT6SDJ2bk3wUA==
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
Subject: [RFC PATCH v11 06/29] security: Pass flags to security_move_mount()
Date: Mon,  7 Dec 2026 06:40:19 +0200
Message-ID: <20261207044042.3902629-7-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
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

Pass the MOVE_MOUNT_* flags from move_mount() to security_move_mount()
and the move_mount LSM hook so security modules can distinguish mount
operations that carry behavioral flags such as cloning versus moving.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/namespace.c                | 9 +++++----
 include/linux/lsm_hook_defs.h | 2 +-
 include/linux/security.h      | 6 ++++--
 security/apparmor/lsm.c       | 2 +-
 security/landlock/fs.c        | 3 ++-
 security/security.c           | 7 ++++---
 security/selinux/hooks.c      | 2 +-
 7 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 5c98b2c5c25a..ffc0f1cecfe7 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4781,12 +4781,13 @@ SYSCALL_DEFINE3(fsmount, int, fs_fd, unsigned int, flags,
 
 static inline int vfs_move_mount(const struct path *from_path,
 				 const struct path *to_path,
+				 unsigned int flags,
 				 enum mnt_tree_flags_t mflags,
 				 struct mnt_namespace *target_mnt_ns)
 {
 	int ret;
 
-	ret = security_move_mount(from_path, to_path);
+	ret = security_move_mount(from_path, to_path, flags);
 	if (ret)
 		return ret;
 
@@ -4913,8 +4914,8 @@ static int move_mount_mntns(int from_dfd, const char __user *from_pathname,
 	if (ret)
 		return ret;
 
-	return vfs_move_mount(&from_path, &to_path, mflags | MNT_TREE_MNTNS,
-			      target_mnt_ns);
+	return vfs_move_mount(&from_path, &to_path, flags,
+			      mflags | MNT_TREE_MNTNS, target_mnt_ns);
 }
 
 /*
@@ -4984,7 +4985,7 @@ SYSCALL_DEFINE5(move_mount,
 	if (ret)
 		return ret;
 
-	return vfs_move_mount(&from_path, &to_path, mflags, NULL);
+	return vfs_move_mount(&from_path, &to_path, flags, mflags, NULL);
 }
 
 /*
diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index 87d9d06710cb..005a350681c3 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -80,7 +80,7 @@ LSM_HOOK(int, 0, sb_clone_mnt_opts, const struct super_block *oldsb,
 	 struct super_block *newsb, unsigned long kern_flags,
 	 unsigned long *set_kern_flags)
 LSM_HOOK(int, 0, move_mount, const struct path *from_path,
-	 const struct path *to_path)
+	 const struct path *to_path, unsigned int flags)
 LSM_HOOK(int, -EOPNOTSUPP, dentry_init_security, struct dentry *dentry,
 	 int mode, const struct qstr *name, const char **xattr_name,
 	 struct lsm_context *cp)
diff --git a/include/linux/security.h b/include/linux/security.h
index 40831fab5470..9c8f8da83251 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -387,7 +387,8 @@ int security_sb_clone_mnt_opts(const struct super_block *oldsb,
 				struct super_block *newsb,
 				unsigned long kern_flags,
 				unsigned long *set_kern_flags);
-int security_move_mount(const struct path *from_path, const struct path *to_path);
+int security_move_mount(const struct path *from_path,
+			const struct path *to_path, unsigned int flags);
 int security_dentry_init_security(struct dentry *dentry, int mode,
 				  const struct qstr *name,
 				  const char **xattr_name,
@@ -858,7 +859,8 @@ static inline int security_sb_clone_mnt_opts(const struct super_block *oldsb,
 }
 
 static inline int security_move_mount(const struct path *from_path,
-				      const struct path *to_path)
+				      const struct path *to_path,
+				      unsigned int flags)
 {
 	return 0;
 }
diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index eaebc3c60c5a..aefa71bc1cd2 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -742,7 +742,7 @@ static int apparmor_sb_mount(const char *dev_name, const struct path *path,
 }
 
 static int apparmor_move_mount(const struct path *from_path,
-			       const struct path *to_path)
+			       const struct path *to_path, unsigned int flags)
 {
 	struct aa_label *label;
 	int error = 0;
diff --git a/security/landlock/fs.c b/security/landlock/fs.c
index 2ab67bcad198..32d882a79001 100644
--- a/security/landlock/fs.c
+++ b/security/landlock/fs.c
@@ -1547,7 +1547,8 @@ static int hook_sb_mount(const char *const dev_name,
 }
 
 static int hook_move_mount(const struct path *const from_path,
-			   const struct path *const to_path)
+			   const struct path *const to_path,
+			   unsigned int flags)
 {
 	size_t handle_layer;
 	const struct landlock_cred_security *const subject =
diff --git a/security/security.c b/security/security.c
index c50f833d55a6..c93c94103d2e 100644
--- a/security/security.c
+++ b/security/security.c
@@ -1185,15 +1185,16 @@ EXPORT_SYMBOL(security_sb_clone_mnt_opts);
  * security_move_mount() - Check permissions for moving a mount
  * @from_path: source mount point
  * @to_path: destination mount point
+ * @flags: MOVE_MOUNT_* flags
  *
- * Check permission before a mount is moved.
+ * Check permission before a mount is moved or cloned.
  *
  * Return: Returns 0 if permission is granted.
  */
 int security_move_mount(const struct path *from_path,
-			const struct path *to_path)
+			const struct path *to_path, unsigned int flags)
 {
-	return call_int_hook(move_mount, from_path, to_path);
+	return call_int_hook(move_mount, from_path, to_path, flags);
 }
 
 /**
diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 5f6a81868341..efa003d0e142 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2835,7 +2835,7 @@ static int selinux_mount(const char *dev_name,
 }
 
 static int selinux_move_mount(const struct path *from_path,
-			      const struct path *to_path)
+			      const struct path *to_path, unsigned int flags)
 {
 	const struct cred *cred = current_cred();
 
-- 
2.47.3

