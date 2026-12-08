Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741139;
	b=SbA82fG54wcRbW87t8b0qARivaWcuTaG567akJCT5zmXvCfxmVW8iTECmylyFDm3an/i
	 VYDB8FM+CfO+t+f5p8idmnxt7scVehsraClzyHW7t3j+LNGrf2jVMfKhRKtdd4OYdaawS
	 2VvrYiH3o3vEkpH5fB6snkOGQ5RDfjWBWfaAn5DwVT9CO/mWjsglRUGGCWvSncl/vqNNO
	 d7qkxE9Lc/iWo97QNi5GC9KsXnmi2CYJsGY0LCiSc7FBV9VrB6LaZohtq2PVr97bd5Fny
	 n22rOURpL2hdCr1nGEXWKP02tZSMWn+0LaKeUfodFdyTooIsTEbFIRqqemXseV/B9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/tmN+fUiNapTan+tT0V+a9l/WNdYz6mOw6Q830rUVNI=;
	b=lMQPlXH7PCUU/QXiEOu3OB77O/ySzuTEtEsirbiw0VmLdu9+UIp6JKXiwMPRloemjj/1
	 Guacwe8NSb/53vaiKk1hZXbcpmSWk23FpthBsXCAgG4b5p3VLZ8l353Szbrmcc5iPLWha
	 U4Z67EQZ3oBr5iPoRLTXHRasvhDLkXJgjk2vyV9iOzIfvQqDveb+e/CvxZNqmiqDRnITR
	 W6UDj1aDUgUQErEKapLmZmZfQtMpEjse7juUqOydOYO1dIaxG+0X0kftpiF+McE3BhaXD
	 D5u+U/FD2N22qVls0tE4ysevwHBBwnOLs4HV1hMd6KtfAQGOAfBoG1iTL80Uo5c6cIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVI15gm5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EA846606A685;
	Tue,  8 Dec 2026 14:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVI15gm5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D58DC1F0092B;
	Tue,  8 Dec 2026 14:45:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741138;
	bh=/tmN+fUiNapTan+tT0V+a9l/WNdYz6mOw6Q830rUVNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KVI15gm5q9meTpTAiUYat26DI3htHkzbg6vhESavsumVAUrxPM9IqxRfmUxCSDhoA
	 OkUWztR/CqPi8Sz3FdvV4Hdao70otJTvXNnotY5aJ3jUDc/2TX3vekih6XJkNS6IvU
	 wbegPxpSJN3qf2FaOKO2AnwMe5UrEdfxFwY5P2qYiTEvXDrlsbAgZtZQub+/JXFbwW
	 +ml2O32NrjGO9TrL9bFM8K34io88AC6ljqxwoSBYMRp9jzkyhCZA3TC+BmSnuJAha0
	 Hadl5tZGqLLjsqJJ/3Bh3RwamlEEE8efg+t3DI333FYWGtcYvY1yFiwgck/Ki5jq8v
	 /QJ1sKQ4A+mYw==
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
Subject: [RFC PATCH v12 07/30] mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS
Date: Tue,  8 Dec 2026 16:44:37 +0200
Message-ID: <20261208144501.1176622-8-jarkko@kernel.org>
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

Unprivileged container managers cannot use open_tree(OPEN_TREE_CLONE) in
the host mount namespace because it requires may_mount() against the
caller's current mount namespace rather than the destination namespace.

Add MOVE_MOUNT_CLONE for use with MOVE_MOUNT_T_MNTNS so move_mount() can
recursively loopback-clone a path from the caller's mount namespace
directly into the target mount namespace file descriptor. Authorize the
operation against CAP_SYS_ADMIN in target_mnt_ns->user_ns, apply
CL_SLAVE | CL_COPY_UNBINDABLE | CL_LOCK_SOURCE when crossing into a
foreign user namespace, and lock cross-user-namespace cloned subtrees
with MNT_LOCKED inside attach_recursive_mnt(). Check destination
constraints before allocating the clone.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/namespace.c             | 143 +++++++++++++++++++++++++++----------
 include/uapi/linux/mount.h |   3 +-
 2 files changed, 107 insertions(+), 39 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index b1de3a7eda39..8ec9d82547f5 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -2598,6 +2598,7 @@ enum mnt_tree_flags_t {
 	MNT_TREE_PROPAGATION = BIT(1),
 	MNT_TREE_MNTNS = BIT(2),
 	MNT_TREE_MNTNS_INIT = BIT(3),
+	MNT_TREE_CLONE = BIT(4),
 };
 
 /**
@@ -3611,14 +3612,25 @@ static int do_remount(const struct path *path, int sb_flags,
 	return err;
 }
 
-static inline int tree_contains_unbindable(struct mount *mnt)
+static bool tree_contains_unbindable(struct mount *mnt, struct dentry *root,
+				     bool cloning)
 {
 	struct mount *p;
-	for (p = mnt; p; p = next_mnt(p, mnt)) {
+
+	if (IS_MNT_UNBINDABLE(mnt))
+		return true;
+
+	for (p = next_mnt(mnt, mnt); p; p = next_mnt(p, mnt)) {
+		if (cloning &&
+		    ((p->mnt_parent == mnt && !is_subdir(p->mnt_mountpoint, root)) ||
+		     is_mnt_ns_file(p->mnt.mnt_root))) {
+			p = skip_mnt_tree(p);
+			continue;
+		}
 		if (IS_MNT_UNBINDABLE(p))
-			return 1;
+			return true;
 	}
-	return 0;
+	return false;
 }
 
 static int do_set_group(const struct path *from_path, const struct path *to_path)
@@ -3720,7 +3732,8 @@ static bool mount_is_ancestor(const struct mount *p1, const struct mount *p2)
 
 /**
  * can_move_mount_beneath - check that we can mount beneath the top mount
- * @mnt_from: mount we are trying to move
+ * @moving: mount being moved, or NULL when cloning a mount tree
+ * @from_root: root dentry of the mount to attach
  * @mnt_to:   mount under which to mount
  * @mp:   mountpoint of @mnt_to
  *
@@ -3736,7 +3749,8 @@ static bool mount_is_ancestor(const struct mount *p1, const struct mount *p2)
  * Context: This function expects namespace_lock() to be held.
  * Return: On success 0, and on error a negative error code is returned.
  */
-static int can_move_mount_beneath(const struct mount *mnt_from,
+static int can_move_mount_beneath(const struct mount *moving,
+				  struct dentry *from_root,
 				  const struct mount *mnt_to,
 				  struct pinned_mountpoint *mp)
 {
@@ -3748,14 +3762,11 @@ static int can_move_mount_beneath(const struct mount *mnt_from,
 	 * CL_COPY_MNT_NS_FILE, together with what is mounted on it, so it
 	 * can't keep anything hidden.
 	 */
-	if (IS_MNT_LOCKED(mnt_to) && is_mnt_ns_file(mnt_from->mnt.mnt_root))
-		return -EINVAL;
-
-	/* Avoid creating shadow mounts during mount propagation. */
-	if (mnt_from->overmount)
+	if (IS_MNT_LOCKED(mnt_to) && is_mnt_ns_file(from_root))
 		return -EINVAL;
 
-	if (mount_is_ancestor(mnt_to, mnt_from))
+	/* Check the topology of an existing source mount. */
+	if (moving && (moving->overmount || mount_is_ancestor(mnt_to, moving)))
 		return -EINVAL;
 
 	/*
@@ -3779,8 +3790,8 @@ static int can_move_mount_beneath(const struct mount *mnt_from,
 	 * @mnt_from itself. This defeats the whole purpose of mounting
 	 * @mnt_from beneath @mnt_to.
 	 */
-	if (check_mnt(mnt_from) &&
-	    propagation_would_overmount(parent_mnt_to, mnt_from, mp->mp))
+	if (moving && check_mnt(moving) &&
+	    propagation_would_overmount(parent_mnt_to, moving, mp->mp))
 		return -EINVAL;
 
 	return 0;
@@ -3841,31 +3852,31 @@ static int do_move_mount(const struct path *old_path,
 {
 	struct mount *old = real_mount(old_path->mnt);
 	struct user_namespace *src_user_ns = NULL;
+	struct mount *cloned = NULL;
 	struct mnt_namespace *dest_mnt_ns;
+	unsigned int copy_flags = 0;
 	int err;
 	bool beneath = flags & MNT_TREE_BENEATH;
+	bool clone = flags & MNT_TREE_CLONE;
 
-	if (!path_mounted(old_path))
+	if (!clone && !path_mounted(old_path))
 		return -EINVAL;
 
 	if (d_is_dir(new_path->dentry) != d_is_dir(old_path->dentry))
 		return -EINVAL;
 
+	if (clone &&
+	    (d_is_symlink(old_path->dentry) ||
+	     mnt_ns_loop_target(old_path->dentry, target_mnt_ns)))
+		return -EINVAL;
+
 	LOCK_MOUNT_MAYBE_BENEATH(mp, new_path, beneath);
 	if (IS_ERR(mp.parent))
 		return PTR_ERR(mp.parent);
 
 	if (flags & MNT_TREE_MNTNS) {
-		u64 seq;
-
-		if (!anon_ns_root(old) || old->mnt_ns == mp.parent->mnt_ns ||
-		    mp.parent->mnt_ns != target_mnt_ns)
+		if (mp.parent->mnt_ns != target_mnt_ns)
 			return -EINVAL;
-		seq = old->mnt_ns->seq_origin;
-		if (seq && seq != target_mnt_ns->ns.ns_id &&
-		    seq != current->nsproxy->mnt_ns->ns.ns_id)
-			return -EINVAL;
-		src_user_ns = old->mnt_ns->user_ns;
 		if (flags & MNT_TREE_MNTNS_INIT) {
 			if (mp.parent != target_mnt_ns->root)
 				return -EBUSY;
@@ -3878,6 +3889,28 @@ static int do_move_mount(const struct path *old_path,
 			if (m == target_mnt_ns->root)
 				return beneath ? -EINVAL : -EBUSY;
 		}
+		if (clone) {
+			if (!check_mnt(old) || old->mnt_ns == target_mnt_ns ||
+			    (old->mnt.mnt_sb->s_flags & SB_NOUSER))
+				return -EINVAL;
+			src_user_ns = old->mnt_ns->user_ns;
+			if (!in_userns(target_mnt_ns->user_ns, src_user_ns))
+				copy_flags = CL_SLAVE | CL_COPY_UNBINDABLE |
+					     CL_LOCK_SOURCE;
+			else
+				copy_flags = CL_COPY_MNT_NS_FILE;
+		} else {
+			u64 seq;
+
+			if (!anon_ns_root(old) ||
+			    old->mnt_ns == mp.parent->mnt_ns)
+				return -EINVAL;
+			seq = old->mnt_ns->seq_origin;
+			if (seq && seq != target_mnt_ns->ns.ns_id &&
+			    seq != current->nsproxy->mnt_ns->ns.ns_id)
+				return -EINVAL;
+			src_user_ns = old->mnt_ns->user_ns;
+		}
 	} else if (check_mnt(old)) {
 		/* if the source is in our namespace... */
 		/* ... it should be detachable from parent */
@@ -3915,25 +3948,47 @@ static int do_move_mount(const struct path *old_path,
 
 		if (mp.parent != over->mnt_parent)
 			over = mp.parent->overmount;
-		err = can_move_mount_beneath(old, over, &mp);
+		err = can_move_mount_beneath(clone ? NULL : old,
+					     old_path->dentry, over, &mp);
 		if (err)
 			return err;
 	}
 
-	/*
-	 * Don't move a mount tree containing unbindable mounts to a destination
-	 * mount which is shared.
-	 */
-	if (IS_MNT_SHARED(mp.parent) && tree_contains_unbindable(old))
+	/* A shared destination cannot receive an unbindable mount. */
+	if (IS_MNT_SHARED(mp.parent) &&
+	    (!clone || (copy_flags & CL_COPY_UNBINDABLE)) &&
+	    tree_contains_unbindable(old, old_path->dentry, clone))
 		return -EINVAL;
+
+	if (clone) {
+		cloned = __do_loopback(old_path, true, copy_flags);
+		if (IS_ERR(cloned))
+			return PTR_ERR(cloned);
+		old = cloned;
+		if (beneath && old->overmount) {
+			err = -EINVAL;
+			goto out_cloned;
+		}
+	}
 	dest_mnt_ns = is_anon_ns(mp.parent->mnt_ns) ?
 		      current->nsproxy->mnt_ns : mp.parent->mnt_ns;
-	if (!check_for_nsfs_mounts(old, dest_mnt_ns))
-		return -ELOOP;
-	if (mount_is_ancestor(old, mp.parent))
-		return -ELOOP;
+	if (!check_for_nsfs_mounts(old, dest_mnt_ns)) {
+		err = -ELOOP;
+		goto out_cloned;
+	}
+	if (mount_is_ancestor(old, mp.parent)) {
+		err = -ELOOP;
+		goto out_cloned;
+	}
 
-	return attach_recursive_mnt(old, &mp, src_user_ns);
+	err = attach_recursive_mnt(old, &mp, src_user_ns);
+out_cloned:
+	if (err && cloned) {
+		lock_mount_hash();
+		umount_tree(cloned, UMOUNT_SYNC);
+		unlock_mount_hash();
+	}
+	return err;
 }
 
 static int do_move_mount_old(const struct path *path, const char *old_name)
@@ -4880,12 +4935,19 @@ static int lookup_move_mount_from(int from_dfd,
  * @flags: MOVE_MOUNT_* flags
  * @mflags: mount tree flags for the attach
  *
- * Attach a detached anonymous mount tree to the mount namespace referred to
- * by @to_dfd. If @to_pathname is "/", the tree becomes the initial root mount
- * on top of the nullfs root, provided that no mount currently covers it.
+ * Attach a mount tree to the mount namespace referred to by @to_dfd. If
+ * @to_pathname is "/", the tree becomes the initial root mount on top of the
+ * nullfs root, provided that no mount currently covers it.
  * Otherwise @to_pathname must be relative and is resolved beneath the live
  * root of the target mount namespace.
  *
+ * Without MOVE_MOUNT_CLONE, the source must be a detached anonymous mount
+ * tree. If it has an origin mount namespace, the origin must be either the
+ * target or the caller's current mount namespace. With MOVE_MOUNT_CLONE,
+ * the source is recursively cloned from the caller's mount namespace,
+ * without requiring OPEN_TREE_CLONE or may_mount() there. In this case the
+ * target must be a different mount namespace.
+ *
  * The caller must have CAP_SYS_ADMIN in the user namespace owning the target
  * mount namespace. Source trees crossing user namespace boundaries are locked
  * with MNT_LOCKED and locked mount flags.
@@ -4989,12 +5051,17 @@ SYSCALL_DEFINE5(move_mount,
 	if (flags & ~MOVE_MOUNT__MASK)
 		return -EINVAL;
 
+	if ((flags & MOVE_MOUNT_CLONE) && !(flags & MOVE_MOUNT_T_MNTNS))
+		return -EINVAL;
+
 	if ((flags & (MOVE_MOUNT_BENEATH | MOVE_MOUNT_SET_GROUP)) ==
 	    (MOVE_MOUNT_BENEATH | MOVE_MOUNT_SET_GROUP))
 		return -EINVAL;
 
 	if (flags & MOVE_MOUNT_SET_GROUP)	mflags |= MNT_TREE_PROPAGATION;
 	if (flags & MOVE_MOUNT_BENEATH)		mflags |= MNT_TREE_BENEATH;
+	if (flags & MOVE_MOUNT_CLONE)
+		mflags |= MNT_TREE_CLONE;
 
 	if (unlikely(flags & MOVE_MOUNT_T_MNTNS)) {
 		if (flags & (MOVE_MOUNT_T_EMPTY_PATH | MOVE_MOUNT_SET_GROUP))
diff --git a/include/uapi/linux/mount.h b/include/uapi/linux/mount.h
index 7d413418426a..cb4f7175db02 100644
--- a/include/uapi/linux/mount.h
+++ b/include/uapi/linux/mount.h
@@ -78,7 +78,8 @@
 #define MOVE_MOUNT_T_MNTNS		0x00000080 /* Resolve to_dfd as mntns fd */
 #define MOVE_MOUNT_SET_GROUP		0x00000100 /* Set sharing group instead */
 #define MOVE_MOUNT_BENEATH		0x00000200 /* Mount beneath top mount */
-#define MOVE_MOUNT__MASK		0x000003f7
+#define MOVE_MOUNT_CLONE		0x00000400 /* Recursively clone from path */
+#define MOVE_MOUNT__MASK		0x000007f7
 
 /*
  * fsopen() flags.
-- 
2.47.3

