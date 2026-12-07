Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618524;
	b=Lg6MKT8l0sfrzGpMLm6Z465CFvLAytOHalThjbKHaauilJB2lG7K9zHka9oghuxCX5PI
	 xEr2pC5kIWtc4dZ7WMlaONGeAjiULAJXqR87q71lug/wnXGLSofhaSMMU0xuUB6JP14Ul
	 wwpho5aR5VZ5LvX5SOPF4xu98koMuA/h+OytreJneC53+LJQKcE8aa1hYjDS723OXngBs
	 kQUjm/lLtFOwKn6fCkIcwLUfDnnLkSlkpfp0PyNj5j8PhK4QdFDQ5HNrQ9oyyqsREIWFZ
	 7+tgPzFvVob+o6aoruvLN+b2d848/P4IDeXiKST0srWwzrpoZqyA+dItvTVGw5gFLdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ucPjX6GDyYMBFbq0qpPFG2J2alIcn6wvUoZNKmYxr3Q=;
	b=kLdKcp+5KKExcvdFFfUark69npRijr2Al9Ax2G1a0ruHKuGFKqo8G/Noaqf6m62mLjnq
	 2WIMkHk7y3KvPnIfgVbeNz+pB03Bu+9YBIUjeoWH2rtTbE5detbKLzIEDdPPWG5m7MW8Q
	 FTGXHAawnV1Vedb0oCFJw0aPYliEq41w9XPdxsuQlxDgkAgU+bT9R/CE9vsj9UknCKWAW
	 RqL4U72T1YSm4ofPEabkrGgmBubZ/sUGlN2lik+zx/zFCbWBWQp8+sw677ufR4T7/MNyU
	 BH/lndwmBQEyLElLD0iB3Ntao+ShsPi4Xe+IQcjjOlrIupF3riMXTgQ7fdy+KL/mptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtjGt0+J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3BE16606A330;
	Mon,  7 Dec 2026 04:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtjGt0+J
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2EC491F00A12;
	Mon,  7 Dec 2026 04:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618523;
	bh=ucPjX6GDyYMBFbq0qpPFG2J2alIcn6wvUoZNKmYxr3Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AtjGt0+JOx/Iz71UM2Vll+4CMNi892IS2Ek/F6R2Y0eY3VnT/VvdmLFJvuBNwCmIv
	 XjnXMDycJkWu362dZ0bI3m/Zs/JseMqaYM4nC4DXu9a2fhqvKWG13OLU+A1ocXHY6p
	 uoaJ3QaaNTHgy3xfonKpfNmhjXXXD4w3GQhF9hb9zv2nspAhZ+QRKZl+OV9zs8rMHQ
	 R+2jDHo3nmjZ+pW8KStGxOBP6NepU4K+gJhHvgYfFJtlwuWZAEJyTTHoegxiDHc2gK
	 ludhFxL3XWdc+kvQnSn73HfZ12E3n67Ul3um+fD29gifW5j4g6ei2ZnGx9md8Tf9Ef
	 x5GoO2e7irf/A==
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
Subject: [RFC PATCH v11 17/29] runfd: Add RUNFD_GET_NSFD ioctl
Date: Mon,  7 Dec 2026 06:40:30 +0200
Message-ID: <20261207044042.3902629-18-jarkko@kernel.org>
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

Standalone namespace operations such as NS_SET_IDMAP and
move_mount(..., MOVE_MOUNT_T_MNTNS) operate on nsfs file descriptors,
requiring a way to obtain member namespace fds from a run file
descriptor before any process has entered it.

Add the RUNFD_GET_NSFD ioctl to open an O_CLOEXEC nsfs file
descriptor for a requested member namespace when the caller holds
CAP_SYS_ADMIN in the run's user namespace, additionally requiring
an ancestor active PID namespace and a running init process for
CLONE_NEWPID.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/internal.h              |  1 -
 include/linux/nsfs.h       |  1 +
 include/uapi/linux/runfd.h | 19 ++++++++++
 kernel/runfd.c             | 76 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 96 insertions(+), 1 deletion(-)

diff --git a/fs/internal.h b/fs/internal.h
index 3f2fbac40f8e..ee3f796241ac 100644
--- a/fs/internal.h
+++ b/fs/internal.h
@@ -250,7 +250,6 @@ extern void mnt_pin_kill(struct mount *m);
  * fs/nsfs.c
  */
 extern const struct dentry_operations ns_dentry_operations;
-int open_namespace(struct ns_common *ns);
 struct file *open_namespace_file(struct ns_common *ns);
 
 /*
diff --git a/include/linux/nsfs.h b/include/linux/nsfs.h
index 731b67fc2fec..40912c1eb5ff 100644
--- a/include/linux/nsfs.h
+++ b/include/linux/nsfs.h
@@ -23,6 +23,7 @@ bool ns_match(const struct ns_common *ns, dev_t dev, ino_t ino);
 int ns_get_name(char *buf, size_t size, struct task_struct *task,
 			const struct proc_ns_operations *ns_ops);
 void nsfs_init(void);
+int open_namespace(struct ns_common *ns);
 
 #define __current_namespace_from_type(__ns)				\
 	_Generic((__ns),						\
diff --git a/include/uapi/linux/runfd.h b/include/uapi/linux/runfd.h
index f46a757b1159..7c4ecc5e4f1c 100644
--- a/include/uapi/linux/runfd.h
+++ b/include/uapi/linux/runfd.h
@@ -7,6 +7,8 @@
 #ifndef _UAPI_LINUX_RUNFD_H
 #define _UAPI_LINUX_RUNFD_H
 
+#include <linux/ioctl.h>
+
 /**
  * enum runfd_flags - Flags for runfd()
  * @RUNFD_AUTOKILL:	Send %SIGKILL to run init on final fd release.
@@ -19,4 +21,21 @@ enum runfd_flags {
 	RUNFD_AUTOKILL	= 0x00000001,
 };
 
+#define RUNFD_IOCTL_MAGIC	0xB9
+
+/**
+ * DOC: RUNFD_GET_NSFD
+ *
+ * ``ioctl(run_fd, RUNFD_GET_NSFD, nstype)`` opens an ``nsfs`` file
+ * descriptor (with ``O_CLOEXEC``) for the member namespace identified by
+ * ``nstype`` (one of ``CLONE_NEWNS``, ``CLONE_NEWCGROUP``,
+ * ``CLONE_NEWUTS``, ``CLONE_NEWIPC``, ``CLONE_NEWUSER``, ``CLONE_NEWPID``,
+ * ``CLONE_NEWNET``, or ``CLONE_NEWTIME``).
+ *
+ * Requires ``CAP_SYS_ADMIN`` in the run's user namespace.
+ * Opening ``CLONE_NEWPID`` additionally requires running in an ancestor
+ * active PID namespace and that run init is running.
+ */
+#define RUNFD_GET_NSFD	_IO(RUNFD_IOCTL_MAGIC, 0x01)
+
 #endif /* _UAPI_LINUX_RUNFD_H */
diff --git a/kernel/runfd.c b/kernel/runfd.c
index c74b7e8e270c..2691cbc5668e 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -27,6 +27,8 @@
 #include <linux/slab.h>
 #include <linux/syscalls.h>
 #include <linux/uaccess.h>
+#include <linux/cgroup_namespace.h>
+#include <linux/ipc_namespace.h>
 #include <linux/mnt_namespace.h>
 #include <linux/nsproxy.h>
 #include <linux/ns_common.h>
@@ -35,6 +37,8 @@
 #include <linux/pid_namespace.h>
 #include <linux/time_namespace.h>
 #include <linux/user_namespace.h>
+#include <linux/uts_namespace.h>
+#include <net/net_namespace.h>
 #include <linux/idr.h>
 #include <uapi/linux/runfd.h>
 
@@ -116,6 +120,76 @@ static __poll_t runfd_poll(struct file *file, poll_table *wait)
 	return mask;
 }
 
+static long runfd_get_nsfd(struct run *run, unsigned long nstype)
+{
+	struct ns_common *ns = NULL;
+
+	if (nstype > UINT_MAX)
+		return -EINVAL;
+	if (!ns_capable(run->user_ns, CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (nstype == CLONE_NEWPID) {
+		if (!pidns_is_ancestor(run->ns->pid_ns_for_children,
+				       task_active_pid_ns(current)))
+			return -EXDEV;
+		if (READ_ONCE(run->state) != RUNFD_RUNNING)
+			return -ESRCH;
+	}
+
+	scoped_guard(spinlock, &run->lock) {
+		switch (nstype) {
+		case CLONE_NEWNS:
+			ns = from_mnt_ns(run->ns->mnt_ns);
+			break;
+		case CLONE_NEWCGROUP:
+			ns = to_ns_common(run->ns->cgroup_ns);
+			break;
+		case CLONE_NEWUTS:
+			ns = to_ns_common(run->ns->uts_ns);
+			break;
+		case CLONE_NEWIPC:
+			ns = to_ns_common(run->ns->ipc_ns);
+			break;
+		case CLONE_NEWUSER:
+			ns = to_ns_common(run->user_ns);
+			break;
+		case CLONE_NEWPID:
+			ns = to_ns_common(run->ns->pid_ns_for_children);
+			break;
+		case CLONE_NEWNET:
+			ns = to_ns_common(run->ns->net_ns);
+			break;
+		case CLONE_NEWTIME:
+#ifdef CONFIG_TIME_NS
+			ns = to_ns_common(run->ns->time_ns);
+			break;
+#else
+			return -EOPNOTSUPP;
+#endif
+		default:
+			return -EINVAL;
+		}
+
+		if (!__ns_ref_get(ns))
+			return -ESRCH;
+	}
+
+	return open_namespace(ns);
+}
+
+static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
+{
+	struct run *run = file->private_data;
+
+	switch (cmd) {
+	case RUNFD_GET_NSFD:
+		return runfd_get_nsfd(run, arg);
+	default:
+		return -ENOIOCTLCMD;
+	}
+}
+
 static int runfd_release(struct inode *inode, struct file *file)
 {
 	struct run *run = file->private_data;
@@ -138,6 +212,8 @@ static int runfd_release(struct inode *inode, struct file *file)
 
 static const struct file_operations runfd_fops = {
 	.poll		= runfd_poll,
+	.unlocked_ioctl	= runfd_ioctl,
+	.compat_ioctl	= runfd_ioctl,
 	.release	= runfd_release,
 };
 
-- 
2.47.3

