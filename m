Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741181;
	b=DEKJcFchT/V0dK5UEGTtC7vGb9GiMdBNF393ibUHpO87agusetLfLqqo3tY/c5PQMlt2
	 /R0IhT4oTA1xcciIumhPqkWc9gGPqDt3AAl/4bY6rBT4RELA+iJTFb3bcRfl1Cra7re0w
	 B36xAKsFoWBoNvlV/UJE1XXyRUdVhOmZaEXjryrVLkCJoB3hR9ix3i5BbcKfiDl3zp8nT
	 dz16Y1Eo6E5rKNngZUvdS4bzj9UBzFNbCy01gg6twJcQQFNH6aQuQbGEC+5vXlVMcZExe
	 OME3j/bynd7Sb3sSZxxUirWQf/LWrsnyIqitGiS9urdufJIx7dEm/foAMz2Tm2ugKyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bRLpEHJ9RCUp4P7QtcPYY23ZfyRVgCzLBV4g8b6OVPs=;
	b=ET1h0yOy9EWzZe0F6zQx9J7KsXh3VJc7WvmSbBSvP3XpihVivNj7ngCkGP1d4dgAQvLR
	 sKq9kLSivFz5ag93GWckmhGYN6GxJ5zU7nl5dvOGwl+8wyAqd2nyk+6zsOZMSqSQOQgG2
	 GUaBsYZUm7t0QidkwuRbdt+pztU13Qg8mSEpCMRJo+fXOr9MjfDw/6QPaUgyEpUloZ79e
	 6OpWZi3ln/ug7eiM9vhU4Pv1s3EHXBnbbhNW1Ejd+9fcopHcXbOUd20HhG5oAkDzWFvOq
	 kN4suaJSNfO0wYa+9OfQfOhFWF+BhKEfSZxtLLNTtAINSmRq5Fmalk8q4ceOAFH82Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buKyU6UY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3DF7E60A261A;
	Tue,  8 Dec 2026 14:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buKyU6UY
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2BC5A1F00A1A;
	Tue,  8 Dec 2026 14:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741180;
	bh=bRLpEHJ9RCUp4P7QtcPYY23ZfyRVgCzLBV4g8b6OVPs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=buKyU6UYXbdE/UbYfRp3NtqCFzALEHpXh40fzlLlYMsceEBKZDS49mn4eJ3SdTTV9
	 JemW9vQsE4LECAqyREMYLkcJWMI9oI9iSqWLuQ6VJFqqpWN7yjHO8KzwU1EYqZ97Kc
	 Z0o4Ay6DPlnnfh93RnFL4/SzUNw8fU8bHz7cOQisPH+RWoKrxovESer0gk4z8uZ/IL
	 XzO35GIpBuY2bST/cWxAK60Ddfeywez9+/dZIgrme2X/Y5TeurZymZ5xZS5cUWS25g
	 0wJgc9Vj2fcbnOmsER6uf4df0NhQUyjP3cYCzRFLdm5F06jvpN7QL68Eqxvx63zUOy
	 clVPxclYFnpFg==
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
Subject: [RFC PATCH v12 18/30] runfd: Add RUNFD_SHARE_NSFD ioctl
Date: Tue,  8 Dec 2026 16:44:48 +0200
Message-ID: <20261208144501.1176622-19-jarkko@kernel.org>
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

Runs start with fresh namespaces, but sidecars and other workloads may
need to share a namespace with the caller or with a separate run.

Add RUNFD_SHARE_NSFD to replace a cgroup, IPC, UTS, network, or time
namespace with a supplied nsfs file descriptor before bootstrap. Require
CAP_SYS_ADMIN in the run's user namespace and, for a foreign namespace,
in its owning user namespace. Mediate every explicit share with the
namespace use hook, including when the caller belongs to the source
namespace, and document its meaning for Landlock.

Add runfd_get_nsproxy() to hand out a stable namespace set. Reject
replacement while another subsystem holds the set.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/admin-guide/LSM/landlock.rst |  21 ++--
 Documentation/trace/events-landlock.rst    |   4 +-
 include/linux/runfd.h                      |   6 ++
 include/uapi/linux/runfd.h                 |  16 +++
 kernel/runfd.c                             | 119 +++++++++++++++++++++
 5 files changed, 152 insertions(+), 14 deletions(-)

diff --git a/Documentation/admin-guide/LSM/landlock.rst b/Documentation/admin-guide/LSM/landlock.rst
index 12d1564cf82b..2eb36eb4da0d 100644
--- a/Documentation/admin-guide/LSM/landlock.rst
+++ b/Documentation/admin-guide/LSM/landlock.rst
@@ -68,18 +68,15 @@ AUDIT_LANDLOCK_ACCESS
         - scope.signal - Signal sending denied
 
     **namespace.*** - Namespace restrictions (ABI 12+):
-        - namespace.use - Namespace use was denied (creation via
-          :manpage:`unshare(2)`, :manpage:`clone(2)`, :manpage:`clone3(2)`,
-          :manpage:`open_tree(2)`, or :manpage:`fsmount(2)`, or joining via
-          :manpage:`setns(2)`);
-          ``namespace_op`` is ``create`` for construction or ``enter`` for
-          use of an existing namespace, for example through :manpage:`setns(2)`.
-          These values describe semantic namespace hooks,
-          not exact system calls.  ``namespace_type`` indicates the type (hex
-          ``CLONE_NEW*`` bitmask), and ``namespace_id`` identifies the namespace
-          object.  For a denied creation, the new namespace never becomes
-          reachable, so its ID is not directly visible from user space.  For a
-          denied entry, this is the exact existing target ID.
+        - namespace.use - Namespace creation or use of an existing namespace
+          was denied. ``namespace_op`` is ``create`` for construction or
+          ``enter`` for use of an existing namespace, for example through
+          :manpage:`setns(2)` or by configuring a run. These values describe
+          namespace hooks, not exact system calls. ``namespace_type`` is the
+          hexadecimal ``CLONE_NEW*`` bitmask. ``namespace_id`` identifies the
+          namespace object. For a denied creation, the new namespace never
+          becomes reachable, so its ID is not directly visible from user space.
+          For denied use, this is the exact ID of the existing namespace.
 
     **capability.*** - Capability restrictions (ABI 12+):
         - capability.use - Capability use was denied;
diff --git a/Documentation/trace/events-landlock.rst b/Documentation/trace/events-landlock.rst
index c04678717c31..28b3366bed7a 100644
--- a/Documentation/trace/events-landlock.rst
+++ b/Documentation/trace/events-landlock.rst
@@ -190,8 +190,8 @@ a member already present still emits an event.
 for namespace construction, for example through :manpage:`clone(2)`,
 :manpage:`clone3(2)`, :manpage:`unshare(2)`, :manpage:`open_tree(2)`, or
 :manpage:`fsmount(2)`, and ``enter`` for use of an existing namespace, for
-example through :manpage:`setns(2)`. These values describe the semantic
-namespace hook, not the exact system call.
+example through :manpage:`setns(2)` or by configuring a run. These values
+describe the namespace hook, not the exact system call.
 ``namespace_type`` is the denied raw ``CLONE_NEW*`` value.  For a denied
 creation, ``namespace_id`` is allocated for the new namespace, which never
 becomes reachable, so its ID is not directly visible from user space.  For a
diff --git a/include/linux/runfd.h b/include/linux/runfd.h
index efa34301d324..b3f425b64baa 100644
--- a/include/linux/runfd.h
+++ b/include/linux/runfd.h
@@ -17,6 +17,7 @@ struct task_struct;
 
 #ifdef CONFIG_RUNFD
 bool runfd_is_file(struct file *file);
+struct nsproxy *runfd_get_nsproxy(struct file *file);
 void runfd_copy(struct pid *pid, struct file *file);
 void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
 #else
@@ -25,6 +26,11 @@ static inline bool runfd_is_file(struct file *file)
 	return false;
 }
 
+static inline struct nsproxy *runfd_get_nsproxy(struct file *file)
+{
+	return NULL;
+}
+
 static inline void runfd_copy(struct pid *pid, struct file *file)
 {
 }
diff --git a/include/uapi/linux/runfd.h b/include/uapi/linux/runfd.h
index 4e14dac67e79..7e8673427ce0 100644
--- a/include/uapi/linux/runfd.h
+++ b/include/uapi/linux/runfd.h
@@ -39,4 +39,20 @@ enum runfd_flags {
  */
 #define RUNFD_GET_NSFD	_IO(RUNFD_IOCTL_MAGIC, 0x01)
 
+/**
+ * DOC: RUNFD_SHARE_NSFD
+ *
+ * ``ioctl(run_fd, RUNFD_SHARE_NSFD, ns_fd)`` replaces the corresponding
+ * member namespace of ``run_fd`` with ``ns_fd`` (``CLONE_NEWCGROUP``,
+ * ``CLONE_NEWIPC``, ``CLONE_NEWUTS``, ``CLONE_NEWNET``, or ``CLONE_NEWTIME``)
+ * while ``run_fd`` is in ``RUNFD_NEW``.
+ *
+ * Requires ``CAP_SYS_ADMIN`` in the run's user namespace, plus
+ * ``CAP_SYS_ADMIN`` in ``ns_fd``'s owning user namespace when the caller is
+ * not already a member of ``ns_fd``. The namespace use policy applies even
+ * when the caller is a member. Fails with ``-EBUSY`` while another user
+ * holds the run's namespace set.
+ */
+#define RUNFD_SHARE_NSFD	_IO(RUNFD_IOCTL_MAGIC, 0x02)
+
 #endif /* _UAPI_LINUX_RUNFD_H */
diff --git a/kernel/runfd.c b/kernel/runfd.c
index 36e127fe1a65..f7738ba8d79f 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -34,11 +34,14 @@
 #include <linux/nsfs.h>
 #include <linux/pid.h>
 #include <linux/pid_namespace.h>
+#include <linux/proc_fs.h>
+#include <linux/proc_ns.h>
 #include <linux/time_namespace.h>
 #include <linux/user_namespace.h>
 #include <linux/uts_namespace.h>
 #include <net/net_namespace.h>
 #include <linux/idr.h>
+#include <linux/security.h>
 #include <uapi/linux/runfd.h>
 
 /**
@@ -181,6 +184,98 @@ static long runfd_get_nsfd(struct run *run, unsigned long nstype)
 	return open_namespace(ns);
 }
 
+static long runfd_share_nsfd(struct run *c, unsigned long arg)
+{
+	struct ns_common *old_time_children = NULL;
+	struct ns_common *old_ns = NULL;
+	struct ns_common *ns;
+	int ret;
+
+	if (arg > INT_MAX)
+		return -EBADF;
+
+	CLASS(fd, f)((int)arg);
+	if (fd_empty(f))
+		return -EBADF;
+	if (!proc_ns_file(fd_file(f)))
+		return -EINVAL;
+
+	ns = get_proc_ns(file_inode(fd_file(f)));
+	switch (ns->ns_type) {
+	case CLONE_NEWCGROUP:
+	case CLONE_NEWIPC:
+	case CLONE_NEWUTS:
+	case CLONE_NEWNET:
+		break;
+	case CLONE_NEWTIME:
+		if (!IS_ENABLED(CONFIG_TIME_NS))
+			return -EOPNOTSUPP;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (!ns_capable(c->user_ns, CAP_SYS_ADMIN))
+		return -EPERM;
+	if (!is_current_namespace(ns) &&
+	    !ns_capable(ns->ops->owner(ns), CAP_SYS_ADMIN))
+		return -EPERM;
+
+	ret = security_namespace_use(ns);
+	if (ret)
+		return ret;
+
+	scoped_guard(spinlock, &c->lock) {
+		if (c->state != RUNFD_NEW ||
+		    refcount_read(&c->ns->count) != 1)
+			return -EBUSY;
+
+		__ns_ref_inc(ns);
+		__ns_ref_active_get(ns);
+
+		switch (ns->ns_type) {
+		case CLONE_NEWCGROUP:
+			old_ns = to_ns_common(c->ns->cgroup_ns);
+			c->ns->cgroup_ns = to_cg_ns(ns);
+			break;
+		case CLONE_NEWIPC:
+			old_ns = to_ns_common(c->ns->ipc_ns);
+			c->ns->ipc_ns = to_ipc_ns(ns);
+			break;
+		case CLONE_NEWUTS:
+			old_ns = to_ns_common(c->ns->uts_ns);
+			c->ns->uts_ns = to_uts_ns(ns);
+			break;
+		case CLONE_NEWNET:
+			old_ns = to_ns_common(c->ns->net_ns);
+			c->ns->net_ns = to_net_ns(ns);
+			break;
+#ifdef CONFIG_TIME_NS
+		case CLONE_NEWTIME:
+			__ns_ref_inc(ns);
+			__ns_ref_active_get(ns);
+			old_ns = to_ns_common(c->ns->time_ns);
+			old_time_children =
+				to_ns_common(c->ns->time_ns_for_children);
+			c->ns->time_ns = to_time_ns(ns);
+			c->ns->time_ns_for_children = to_time_ns(ns);
+			break;
+#endif
+		default:
+			WARN_ON_ONCE(1);
+			break;
+		}
+	}
+
+	__ns_ref_active_put(old_ns);
+	old_ns->ops->put(old_ns);
+	if (old_time_children) {
+		__ns_ref_active_put(old_time_children);
+		old_time_children->ops->put(old_time_children);
+	}
+	return 0;
+}
+
 static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct run *run = file->private_data;
@@ -188,6 +283,8 @@ static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	switch (cmd) {
 	case RUNFD_GET_NSFD:
 		return runfd_get_nsfd(run, arg);
+	case RUNFD_SHARE_NSFD:
+		return runfd_share_nsfd(run, arg);
 	default:
 		return -ENOIOCTLCMD;
 	}
@@ -220,6 +317,28 @@ static const struct file_operations runfd_fops = {
 	.release	= runfd_release,
 };
 
+/**
+ * runfd_get_nsproxy() - Get the namespace set of a run
+ * @file: a run file
+ *
+ * ``RUNFD_SHARE_NSFD`` fails with ``-EBUSY`` until the returned set is
+ * released with put_nsproxy(), so its members stay fixed while it is held.
+ *
+ * Return: the namespace set, or %NULL if @file is not a run file.
+ */
+struct nsproxy *runfd_get_nsproxy(struct file *file)
+{
+	struct run *c;
+
+	if (!runfd_is_file(file))
+		return NULL;
+
+	c = file->private_data;
+	guard(spinlock)(&c->lock);
+	get_nsproxy(c->ns);
+	return c->ns;
+}
+
 bool runfd_is_file(struct file *file)
 {
 	return file->f_op == &runfd_fops;
-- 
2.47.3

