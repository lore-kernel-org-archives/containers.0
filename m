Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741119;
	b=rioHIaFE3KN7wsk9TAxnugO1/iPE9BGQMQHvnea7rK20wE65gFfpannq+MA2hd5zuc8T
	 NgU0P+kMz8NLmeDSuQt1s/DyIntguB25zwvCRA7CkP5IAvTL3gs7PxnasA8FgZr638x5O
	 m6R/kjO6/ybZ7bCLg4DXxECuiH6AqqtKy1F87zbmXrTQ4GdR6Oc+JSI7a2cv18HChHZrH
	 8ekfR6mOLBTjbdAtOom0fSa+CFhfSlIYk0TCWrgnxncrAnNr3qesh++iP129d6ZDWrJUi
	 0Y/o3SEt/Jr6ZZvYJtIkIZ6Qy8+xvAGs7emruJufnxGpsMyStR7wnUi8RGHsy8kYlaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741119;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xFM+2I16mwI0E2D0rAqKELiO0tsUSSPCZPVSQ7l4700=;
	b=mCvEBAdY5Xt1edwu26hXuoX5LK+2qo7wtlogX2cGAvXoYSrpWlH3kitdB/6x3Osk+vy5
	 79sy5U6lKqi58tVHddfRidLICghoSii/pvN7FZga9wYqqIl6q6K2UEl2VQ/8fYansjrwN
	 cYaZR/G2nYcOgubVqQy4h9vx4Jkp6bqguO1Re6c9HdKOgysFpaHWICFdS2yLqyvyOw59c
	 iNitpdGg/rDKuBq50h6rtKmnGXQ6i8q6BBI5XornOy/S9455Yfw7Ni8rydeenu/94ks+L
	 I4D8oKKDfr9g+xlY7L+nfBkLeNgwmDRZKRG0uSID+dbWbcOV6DdDSsy67n5gVfb+kBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EquJdbJ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 36EA8606A330;
	Tue,  8 Dec 2026 14:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EquJdbJ3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 51E6B1F00A15;
	Tue,  8 Dec 2026 14:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741119;
	bh=xFM+2I16mwI0E2D0rAqKELiO0tsUSSPCZPVSQ7l4700=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EquJdbJ34h5j2O33CCFp0DMeAvaZMwjYo9JOiX0O/49hk/WykSc9ss/ykajq8NdSL
	 GLRdB7gmu8hRjGamQ0riv/sCbuvFSt9UCqc5J/5eHnPJhi+TA3Lb5dLyD1QU6Tnbp8
	 HsCypkIaB5MkGVZKSaB2+id8GWw5yTE3QW5PmNYKXr8XI2Eey+I4oKXA1lDW5+8JO2
	 7F7y4C11+/OZNY1e/dhmTv+gV2FLtiU/Fpjs3ZXVnH8fSIVZ+Bq7eBopLjg2CcsRiR
	 dq8h+IUWvcH87D1lg9Tyhs0aYFrB7qpoNq/EEplz1BSP3ARMyscWO/WEC/mCg9CtJU
	 6riFf/Gp4r+cg==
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
Subject: [RFC PATCH v12 02/30] userns: Add NS_SET_IDMAP ioctl
Date: Tue,  8 Dec 2026 16:44:32 +0200
Message-ID: <20261208144501.1176622-3-jarkko@kernel.org>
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

ID mappings are set up by writing text to /proc/<pid>/uid_map and its
siblings. This requires a live task inside the namespace, and the
capabilities are checked against whoever opened the proc file. As a
result, an unprivileged process cannot pass its user namespace to a
privileged mapping helper.

Add NS_SET_IDMAP to validate the requested UID, GID and project ID
maps before installing any of them. A failed request leaves the maps
and setgroups policy unchanged. Installing a GID map denies
setgroups(2) unless USERNS_SETGROUPS_ALLOWED is set.

Require CAP_SYS_ADMIN over the target namespace in the caller, not the
file opener, so an nsfs descriptor alone cannot authorize mapping
changes. Check parent ID ranges against the caller as well.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/nsfs.c                      |   9 ++
 include/linux/user_namespace.h |  15 ++-
 include/uapi/linux/nsfs.h      |  49 ++++++++
 kernel/user_namespace.c        | 208 ++++++++++++++++++++++++++++++++-
 4 files changed, 272 insertions(+), 9 deletions(-)

diff --git a/fs/nsfs.c b/fs/nsfs.c
index 8179d69da038..f246930c9fa3 100644
--- a/fs/nsfs.c
+++ b/fs/nsfs.c
@@ -194,6 +194,8 @@ static bool nsfs_ioctl_valid(unsigned int cmd)
 		return extensible_ioctl_valid(cmd, NS_MNT_GET_NEXT, MNT_NS_INFO_SIZE_VER0);
 	case _IOC_NR(NS_MNT_GET_PREV):
 		return extensible_ioctl_valid(cmd, NS_MNT_GET_PREV, MNT_NS_INFO_SIZE_VER0);
+	case _IOC_NR(NS_SET_IDMAP):
+		return extensible_ioctl_valid(cmd, NS_SET_IDMAP, USERNS_IDMAP_SIZE_VER0);
 	}
 
 	return false;
@@ -360,6 +362,13 @@ static long ns_ioctl(struct file *filp, unsigned int ioctl,
 		ret = fd_publish(fdf);
 		break;
 	}
+	case _IOC_NR(NS_SET_IDMAP):
+		if (ns->ns_type != CLONE_NEWUSER)
+			return -EINVAL;
+
+		return userns_set_idmap(to_user_ns(ns),
+					(const struct userns_idmap __user *)arg,
+					_IOC_SIZE(ioctl));
 	default:
 		ret = -ENOTTY;
 	}
diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
index a16577de74ec..4b6c46b3db46 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -42,11 +42,11 @@ static inline u32 uid_gid_map_nr_extents(const struct uid_gid_map *map)
 	return smp_load_acquire(&map->nr_extents);
 }
 
-#define USERNS_SETGROUPS_ALLOWED 1UL
-
-#define USERNS_INIT_FLAGS USERNS_SETGROUPS_ALLOWED
+#define USERNS_STATE_SETGROUPS_ALLOWED 1UL
+#define USERNS_INIT_FLAGS USERNS_STATE_SETGROUPS_ALLOWED
 
 struct ucounts;
+struct userns_idmap;
 
 enum ucount_type {
 	UCOUNT_USER_NAMESPACES,
@@ -214,6 +214,8 @@ extern bool in_userns(const struct user_namespace *ancestor,
 		       const struct user_namespace *child);
 extern bool current_in_userns(const struct user_namespace *target_ns);
 struct ns_common *ns_get_owner(struct ns_common *ns);
+long userns_set_idmap(struct user_namespace *ns,
+		      const struct userns_idmap __user *map, size_t size);
 
 #if IS_ENABLED(CONFIG_KUNIT)
 extern int uid_gid_map_insert_extent(struct uid_gid_map *map,
@@ -265,6 +267,13 @@ static inline struct ns_common *ns_get_owner(struct ns_common *ns)
 {
 	return ERR_PTR(-EPERM);
 }
+
+static inline long userns_set_idmap(struct user_namespace *ns,
+				    const struct userns_idmap __user *map,
+				    size_t size)
+{
+	return -EPERM;
+}
 #endif
 
 #endif /* _LINUX_USER_H */
diff --git a/include/uapi/linux/nsfs.h b/include/uapi/linux/nsfs.h
index e5909266ec3f..cae5f099b402 100644
--- a/include/uapi/linux/nsfs.h
+++ b/include/uapi/linux/nsfs.h
@@ -44,6 +44,55 @@ struct mnt_ns_info {
 #define NS_GET_MNTNS_ID		_IOR(NSIO, 5,  __u64)
 #define NS_GET_ID		_IOR(NSIO, 13, __u64)
 
+/**
+ * struct userns_idmap_extent - user namespace ID mapping range
+ * @first: first ID in the target user namespace
+ * @lower_first: first ID in the parent user namespace
+ * @count: number of IDs in the range
+ * @reserved: reserved for future use, must be zero
+ */
+struct userns_idmap_extent {
+	__u32 first;
+	__u32 lower_first;
+	__u32 count;
+	__u32 reserved;
+};
+
+/**
+ * enum userns_flags - user namespace flags for NS_SET_IDMAP
+ * @USERNS_SETGROUPS_ALLOWED: allow setgroups(2) once a gid mapping exists
+ */
+enum userns_flags {
+	USERNS_SETGROUPS_ALLOWED	= (1 << 0),
+};
+
+/**
+ * struct userns_idmap - NS_SET_IDMAP request structure
+ * @nr_uid_extents: number of entries in @uid_extents
+ * @nr_gid_extents: number of entries in @gid_extents
+ * @nr_projid_extents: number of entries in @projid_extents
+ * @flags: bit mask of userns_flags values
+ * @uid_extents: pointer to an array of uid mapping ranges
+ * @gid_extents: pointer to an array of gid mapping ranges
+ * @projid_extents: pointer to an array of projid mapping ranges
+ *
+ * Structure for passing ID mappings to the NS_SET_IDMAP ioctl.
+ */
+struct userns_idmap {
+	__u32 nr_uid_extents;
+	__u32 nr_gid_extents;
+	__u32 nr_projid_extents;
+	__u32 flags;
+	__aligned_u64 uid_extents;
+	__aligned_u64 gid_extents;
+	__aligned_u64 projid_extents;
+};
+
+#define USERNS_IDMAP_SIZE_VER0 40 /* sizeof first published struct */
+
+/* Set ID mappings of a user namespace. */
+#define NS_SET_IDMAP		_IOW(NSIO, 14, struct userns_idmap)
+
 enum init_ns_ino {
 	IPC_NS_INIT_INO		= 0xEFFFFFFFU,
 	UTS_NS_INIT_INO		= 0xEFFFFFFEU,
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index f6d952b60193..b15cc0c62dba 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -23,6 +23,7 @@
 #include <linux/bsearch.h>
 #include <linux/sort.h>
 #include <linux/nstree.h>
+#include <uapi/linux/nsfs.h>
 
 static struct kmem_cache *user_ns_cachep __ro_after_init;
 static DEFINE_MUTEX(userns_state_mutex);
@@ -149,7 +150,7 @@ int create_user_ns(struct cred *new)
 	set_userns_rlimit_max(ns, UCOUNT_RLIMIT_MEMLOCK, rlimit(RLIMIT_MEMLOCK));
 	ns->ucounts = ucounts;
 
-	/* Inherit USERNS_SETGROUPS_ALLOWED from our parent */
+	/* Inherit the setgroups policy from our parent. */
 	mutex_lock(&userns_state_mutex);
 	ns->flags = parent_ns->flags;
 	mutex_unlock(&userns_state_mutex);
@@ -1027,7 +1028,7 @@ static bool unpriv_idmap_permitted(const struct user_namespace *ns,
 	if (cap_setid == CAP_SETUID)
 		return uid_eq(make_kuid(ns->parent, id), cred->euid);
 	if (cap_setid == CAP_SETGID)
-		return !(ns_flags & USERNS_SETGROUPS_ALLOWED) &&
+		return !(ns_flags & USERNS_STATE_SETGROUPS_ALLOWED) &&
 		       gid_eq(make_kgid(ns->parent, id), cred->egid);
 	return false;
 }
@@ -1152,6 +1153,201 @@ static ssize_t map_write(struct file *file, const char __user *buf,
 	return ret;
 }
 
+static bool caller_idmap_permitted(struct user_namespace *ns, int cap_setid,
+				   unsigned long ns_flags,
+				   const struct uid_gid_map *new_map)
+{
+	const struct cred *cred = current_cred();
+
+	if (cap_setid == CAP_SETUID && idmap_maps_root(new_map)) {
+		if (cred->user_ns == ns) {
+			if (!ns->parent_could_setfcap)
+				return false;
+		} else {
+			if (!ns_capable(ns->parent, CAP_SETFCAP))
+				return false;
+		}
+	}
+
+	if (unpriv_idmap_permitted(ns, cred, cap_setid, ns_flags, new_map))
+		return true;
+
+	/* Project IDs require no privilege, as in new_idmap_permitted(). */
+	if (!cap_valid(cap_setid))
+		return true;
+
+	return ns_capable(ns->parent, cap_setid);
+}
+
+static int prepare_caller_idmap(struct user_namespace *ns, int cap_setid,
+				unsigned long ns_flags,
+				struct uid_gid_map *new_map,
+				struct uid_gid_map *parent_map)
+{
+	if (!caller_idmap_permitted(ns, cap_setid, ns_flags, new_map))
+		return -EPERM;
+
+	return resolve_new_idmap(new_map, parent_map);
+}
+
+static int parse_user_idmap_extents(__u64 uptr, __u32 nr_extents,
+				    struct uid_gid_map *new_map)
+{
+	const struct userns_idmap_extent __user *uext = u64_to_user_ptr(uptr);
+	unsigned int i;
+	int ret;
+
+	if (!nr_extents || nr_extents > UID_GID_MAP_MAX_EXTENTS || !uptr)
+		return -EINVAL;
+
+	for (i = 0; i < nr_extents; i++) {
+		struct userns_idmap_extent kext;
+		struct uid_gid_extent extent;
+
+		if (copy_from_user(&kext, &uext[i], sizeof(kext)))
+			return -EFAULT;
+		if (kext.reserved)
+			return -EINVAL;
+
+		extent.first = kext.first;
+		extent.lower_first = kext.lower_first;
+		extent.count = kext.count;
+
+		ret = validate_and_insert_extent(new_map, &extent);
+		if (ret < 0)
+			return ret;
+	}
+	return 0;
+}
+
+/**
+ * userns_set_idmap() - set the ID mappings of a user namespace
+ * @ns: user namespace to configure
+ * @map: userspace pointer to the NS_SET_IDMAP request
+ * @size: size of the request in bytes
+ *
+ * Validate all requested uid, gid and projid mappings before installing any
+ * of them. On failure, neither the mappings nor the setgroups policy change.
+ * A gid mapping also sets the setgroups policy. The caller must have
+ * CAP_SYS_ADMIN in @ns, as the nsfs file itself grants no authority. The
+ * parent ids are checked against the caller.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+long userns_set_idmap(struct user_namespace *ns,
+		      const struct userns_idmap __user *map, size_t size)
+{
+	struct uid_gid_map new_uid = {}, new_gid = {}, new_projid = {};
+	struct userns_idmap req = {};
+	unsigned long new_flags;
+	unsigned int flags;
+	int ret;
+
+	BUILD_BUG_ON(sizeof(struct userns_idmap) != USERNS_IDMAP_SIZE_VER0);
+
+	ret = copy_struct_from_user(&req, sizeof(req), map, size);
+	if (ret)
+		return ret;
+	flags = req.flags;
+	if (flags & ~USERNS_SETGROUPS_ALLOWED)
+		return -EINVAL;
+	if (!req.nr_uid_extents != !req.uid_extents ||
+	    !req.nr_gid_extents != !req.gid_extents ||
+	    !req.nr_projid_extents != !req.projid_extents)
+		return -EINVAL;
+	if (!req.nr_uid_extents && !req.nr_gid_extents &&
+	    !req.nr_projid_extents)
+		return -EINVAL;
+	if ((flags & USERNS_SETGROUPS_ALLOWED) && !req.nr_gid_extents)
+		return -EINVAL;
+
+	if (!ns->parent)
+		return -EPERM;
+	if (current_user_ns() != ns && current_user_ns() != ns->parent)
+		return -EPERM;
+
+	if (!ns_capable(ns, CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (req.nr_uid_extents) {
+		ret = parse_user_idmap_extents(req.uid_extents,
+					       req.nr_uid_extents, &new_uid);
+		if (ret < 0)
+			goto out_free;
+	}
+	if (req.nr_gid_extents) {
+		ret = parse_user_idmap_extents(req.gid_extents,
+					       req.nr_gid_extents, &new_gid);
+		if (ret < 0)
+			goto out_free;
+	}
+	if (req.nr_projid_extents) {
+		ret = parse_user_idmap_extents(req.projid_extents,
+					       req.nr_projid_extents,
+					       &new_projid);
+		if (ret < 0)
+			goto out_free;
+	}
+
+	mutex_lock(&userns_state_mutex);
+	new_flags = ns->flags;
+	ret = -EPERM;
+
+	if (req.nr_uid_extents && ns->uid_map.nr_extents != 0)
+		goto out_unlock;
+	if (req.nr_gid_extents && ns->gid_map.nr_extents != 0)
+		goto out_unlock;
+	if (req.nr_projid_extents && ns->projid_map.nr_extents != 0)
+		goto out_unlock;
+
+	if (req.nr_gid_extents) {
+		if ((flags & USERNS_SETGROUPS_ALLOWED) &&
+		    !(new_flags & USERNS_STATE_SETGROUPS_ALLOWED))
+			goto out_unlock;
+		if (!(flags & USERNS_SETGROUPS_ALLOWED))
+			new_flags &= ~USERNS_STATE_SETGROUPS_ALLOWED;
+	}
+
+	if (req.nr_uid_extents) {
+		ret = prepare_caller_idmap(ns, CAP_SETUID, new_flags, &new_uid,
+					   &ns->parent->uid_map);
+		if (ret < 0)
+			goto out_unlock;
+	}
+	if (req.nr_gid_extents) {
+		ret = prepare_caller_idmap(ns, CAP_SETGID, new_flags, &new_gid,
+					   &ns->parent->gid_map);
+		if (ret < 0)
+			goto out_unlock;
+	}
+	if (req.nr_projid_extents) {
+		ret = prepare_caller_idmap(ns, -1, new_flags, &new_projid,
+					   &ns->parent->projid_map);
+		if (ret < 0)
+			goto out_unlock;
+	}
+
+	if (new_flags != ns->flags)
+		WRITE_ONCE(ns->flags, new_flags);
+	if (req.nr_uid_extents)
+		commit_new_idmap(&ns->uid_map, &new_uid);
+	if (req.nr_gid_extents)
+		commit_new_idmap(&ns->gid_map, &new_gid);
+	if (req.nr_projid_extents)
+		commit_new_idmap(&ns->projid_map, &new_projid);
+
+	mutex_unlock(&userns_state_mutex);
+	return 0;
+
+out_unlock:
+	mutex_unlock(&userns_state_mutex);
+out_free:
+	free_new_idmap(&new_uid);
+	free_new_idmap(&new_gid);
+	free_new_idmap(&new_projid);
+	return ret;
+}
+
 ssize_t proc_uid_map_write(struct file *file, const char __user *buf,
 			   size_t size, loff_t *ppos)
 {
@@ -1240,7 +1436,7 @@ int proc_setgroups_show(struct seq_file *seq, void *v)
 	unsigned long userns_flags = READ_ONCE(ns->flags);
 
 	seq_printf(seq, "%s\n",
-		   (userns_flags & USERNS_SETGROUPS_ALLOWED) ?
+		   (userns_flags & USERNS_STATE_SETGROUPS_ALLOWED) ?
 		   "allow" : "deny");
 	return 0;
 }
@@ -1290,7 +1486,7 @@ ssize_t proc_setgroups_write(struct file *file, const char __user *buf,
 		/* Enabling setgroups after setgroups has been disabled
 		 * is not allowed.
 		 */
-		if (!(ns->flags & USERNS_SETGROUPS_ALLOWED))
+		if (!(ns->flags & USERNS_STATE_SETGROUPS_ALLOWED))
 			goto out_unlock;
 	} else {
 		/* Permanently disabling setgroups after setgroups has
@@ -1298,7 +1494,7 @@ ssize_t proc_setgroups_write(struct file *file, const char __user *buf,
 		 */
 		if (ns->gid_map.nr_extents != 0)
 			goto out_unlock;
-		ns->flags &= ~USERNS_SETGROUPS_ALLOWED;
+		ns->flags &= ~USERNS_STATE_SETGROUPS_ALLOWED;
 	}
 	mutex_unlock(&userns_state_mutex);
 
@@ -1322,7 +1518,7 @@ bool userns_may_setgroups(const struct user_namespace *ns)
 	 */
 	allowed = ns->gid_map.nr_extents != 0;
 	/* Is setgroups allowed? */
-	allowed = allowed && (ns->flags & USERNS_SETGROUPS_ALLOWED);
+	allowed = allowed && (ns->flags & USERNS_STATE_SETGROUPS_ALLOWED);
 	mutex_unlock(&userns_state_mutex);
 
 	return allowed;
-- 
2.47.3

