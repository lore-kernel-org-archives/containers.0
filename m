Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741177;
	b=YEYXBPd5nQGmiG6W2iPqWBN0baRlswgKT4FRczqPi/SVTVZFgWbT6MefIP73mImlIYnG
	 u0ubUGtPkAZZ60QenlF1GllUd+C5KQPCV9U2jyEOFrs8u3zvVcabCJNRy7BclEDipZ2AT
	 9VJQdBsGDAVZqIqT/+AZd8+/n9SSlzopAnxMveRbghsM0hTHooVVJNCcFCO0AURqI+vTc
	 g6N/PtoQ4EpW0QZxLIGAM51iCMkvdqoNjZYW1xTSYBJSFJJHWAx1i7xLj1+JXoEnk1WGO
	 r2fDPeA4oLS2ow7DODe2xsXghK1qBtiHR9Rp1q8ueW5pz1xX37RjcSOWGyLu9vsxfNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NuG+aiD5XMmdPuxqeJ5tvdaS/LXwUQ+M3uf4Uj6IyQ0=;
	b=isBJWsZ3m7+6mQi02N0QbpkrKmdmor9jZh+uOQ+EtLXpDT8ScYJ0dTSDFk+RMJmbXoD5
	 YPd1qGNYuE28y8AnnsA1YOBi7qzJ4oKwBfr1SsCwOyvgdln1YB0tlGufKlAeKQjmsicvs
	 H4htHQIdML+mBOuLPh2LTa1PmUa6O+EgyWU6Z8Uv4kqW3NXC3pfFCLs+nfyrjtMNPeYzm
	 eXcrsexwT9L2p83SEgOkfa1XSo6kyuJnbtA5qkmTjEzGZuD/J5exqxfIR9SdRUqs6xn1G
	 c/f0pc3eMqD499+xC8YUD00jD6Gt9RbrXEsyA7rRdQAEO3I3PSK9p9F0NkIOu8tC1kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRkNOx4+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 31A6C606A336;
	Tue,  8 Dec 2026 14:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRkNOx4+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5549F1F0092B;
	Tue,  8 Dec 2026 14:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741177;
	bh=NuG+aiD5XMmdPuxqeJ5tvdaS/LXwUQ+M3uf4Uj6IyQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RRkNOx4+ybJd8LwGMpQ9VVR6fTpsmWAAIrgDsGqhh0GwmNPSPaBsrYsxPrRbgaFEY
	 fA4k2MgLYAuwvKtZ+M+iZfO6rTUpA/i+JnwZeZSJsem0qD9skW63V1Kb2vGFfx5lbO
	 gol/funLqw8PNmU7kXdBZRaypWs1EpmkHIg3rnlBAoBxvykECJczPO9po3XfLKjMFb
	 6MvBGD3EjmlXl5XtCpqgfFbNkZD2M/sjAj9KTYXeoYvlAQC8VEMU6EyMnU0rrEDwhw
	 G7lYuAjT+qhYuuolcp6eDoJV1/mJCDVt+7y/mAWvpszDlJbZ7q3Zxhj5i1gsBRKHLu
	 1IOtNs6o5c7iw==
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
Subject: [RFC PATCH v12 17/30] runfd: Add RUNFD_GET_NSFD ioctl
Date: Tue,  8 Dec 2026 16:44:47 +0200
Message-ID: <20261208144501.1176622-18-jarkko@kernel.org>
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
 include/uapi/linux/runfd.h | 20 +++++++++
 kernel/runfd.c             | 85 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 106 insertions(+), 1 deletion(-)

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
index ada0cb6ad72a..4e14dac67e79 100644
--- a/include/uapi/linux/runfd.h
+++ b/include/uapi/linux/runfd.h
@@ -7,6 +7,8 @@
 #ifndef _UAPI_LINUX_RUNFD_H
 #define _UAPI_LINUX_RUNFD_H
 
+#include <linux/ioctl.h>
+
 /**
  * enum runfd_flags - Flags for runfd()
  * @RUNFD_AUTOKILL:	Send %SIGKILL to run init on final run file release.
@@ -19,4 +21,22 @@ enum runfd_flags {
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
+ * Requires ``CAP_SYS_ADMIN`` in the run's user namespace. Opening a foreign
+ * namespace is subject to the namespace use policy.
+ * Opening ``CLONE_NEWPID`` additionally requires running in an ancestor
+ * active PID namespace and that run init is running.
+ */
+#define RUNFD_GET_NSFD	_IO(RUNFD_IOCTL_MAGIC, 0x01)
+
 #endif /* _UAPI_LINUX_RUNFD_H */
diff --git a/kernel/runfd.c b/kernel/runfd.c
index fae612eab7c0..36e127fe1a65 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -26,6 +26,8 @@
 #include <linux/slab.h>
 #include <linux/syscalls.h>
 #include <linux/uaccess.h>
+#include <linux/cgroup_namespace.h>
+#include <linux/ipc_namespace.h>
 #include <linux/mnt_namespace.h>
 #include <linux/nsproxy.h>
 #include <linux/ns_common.h>
@@ -34,6 +36,8 @@
 #include <linux/pid_namespace.h>
 #include <linux/time_namespace.h>
 #include <linux/user_namespace.h>
+#include <linux/uts_namespace.h>
+#include <net/net_namespace.h>
 #include <linux/idr.h>
 #include <uapi/linux/runfd.h>
 
@@ -110,6 +114,85 @@ static __poll_t runfd_poll(struct file *file, poll_table *wait)
 	return mask;
 }
 
+static long runfd_get_nsfd(struct run *run, unsigned long nstype)
+{
+	struct ns_common *ns = NULL;
+	int ret;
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
+	if (!is_current_namespace(ns)) {
+		ret = security_namespace_use(ns);
+		if (ret) {
+			ns->ops->put(ns);
+			return ret;
+		}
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
@@ -132,6 +215,8 @@ static int runfd_release(struct inode *inode, struct file *file)
 
 static const struct file_operations runfd_fops = {
 	.poll		= runfd_poll,
+	.unlocked_ioctl	= runfd_ioctl,
+	.compat_ioctl	= runfd_ioctl,
 	.release	= runfd_release,
 };
 
-- 
2.47.3

