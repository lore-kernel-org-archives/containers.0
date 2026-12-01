Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094699;
	b=Vew7XR3GgkQVVtdkTfhbyt5MJbessMkKlNe0x6VcbcynARO0ggPotZe0AipBumFLjpHJ
	 A64xsqL+HoqU3vh8w7OYdlwSr0ms9SrpmQI1YvOWp9Scgvi1ZfYI5P/8xfG8RW+4bGTro
	 qS5simlMYlOupGWTprUFYUt+61c2kydd13VnLMmZTVkE1o6ptqnTRQ/VzG3Xq2J3QeXJa
	 lxVyHt5IlrrVSNvd4FUgODOY8q/327XJYJsoVywTXqDPvWrM/xy8em3xsjKi2L4+ReIBG
	 gSfSwVo5ynrRmaJ9KOD/8cYIHGrkmKXe739dctMLrmFo2nOTOKdDGQgiGGcJQjnCxfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wJnqg5ovulVP8pJ/uYKd8suixzl4eViczA/r+W0sC6U=;
	b=tFUs/8F/YuO0n/6e886+MBa7gtzZ196c9eTOhTnzswRThve3hc6wYRWUra9dIgmKrGV/
	 3mHQWwgsFzspEH7lj9Yheu/FwiRdIO4q6DJ0QPQS/FxI3Hnmc7BOg+o27Ms1QerBJUz2s
	 HVtm3i2GedaO4Xzdt8x8Og8cFUFAIktSf+OEjpVEM8zhiQiFO1mW6NEOQU6a2/y89QTQb
	 rfS+chahFsKpPoRyUd2wmfDCCBMtMNzsqnDe7F6qOcS1rkDKaZapNMnY0Y5CfkotFPZ4m
	 11GYRRuVmRHCCsKU++1rVxK99H91sJ6pobQQVaxyc2+4WMWAgVG1MI8P/JX2ATJNKZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPHaLzJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5E337606A695;
	Tue,  1 Dec 2026 03:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPHaLzJk
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 71F751F00930;
	Tue,  1 Dec 2026 03:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094699;
	bh=wJnqg5ovulVP8pJ/uYKd8suixzl4eViczA/r+W0sC6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SPHaLzJkT10z74iwheVxxsfpqq4kjEDcCZqUoUjNbeV1TFLlOe6k960JUsp0ixav4
	 098myv1KEb4t4py8Fz3If1JKX0XfwIi+WWtqwgR4KlFooiBJNCPxO9b8NJbAJbBbqd
	 bu2K/e8ZNBbbFYO8tkoE15RfeGGJvSjhZn7d2a9hKB6Ludz4RLgqDUblgny4fGio5N
	 Y7Z52vDY3vsCDTrBd0y5C6e7nyHhI0AfrMPV2OXOK7nBGVB2lZEVi8ONYF675pZtG6
	 W3IXl1X5ks/kP0Kk+mWKiHFQz5f7vW3UV0hfg7ZCm5ghyU43mGg6xU0bi9/C0KdmC4
	 uW4OWFOUR+b3A==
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
Subject: [RFC PATCH v9 17/29] exit: Support P_NSEXEC in waitid()
Date: Tue,  1 Dec 2026 05:09:49 +0200
Message-ID: <20261201031002.593830-18-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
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

wait4() and waitid() only allow a parent or subreaper to collect exit
status, so an external manager holding an nsexec file descriptor cannot
wait on an nsexec init process forked by another process or observe
exit status multiple times across observers.

Add P_NSEXEC to waitid() and wire kernel_waitid() to nsexec_waitid()
to wait freezably and interruptibly on an nsexec file descriptor until
the nsexec reaches NSEXEC_DEAD and populate siginfo_t with init's
caller-visible TGID, munged UID, and exit status without consuming it.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/nsexec.h    | 10 +++++
 include/uapi/linux/wait.h |  1 +
 kernel/exit.c             |  4 ++
 kernel/nsexec.c           | 83 +++++++++++++++++++++++++++++++++++++++
 4 files changed, 98 insertions(+)

diff --git a/include/linux/nsexec.h b/include/linux/nsexec.h
index 443561072578..e6d772482d1f 100644
--- a/include/linux/nsexec.h
+++ b/include/linux/nsexec.h
@@ -19,8 +19,10 @@ struct file;
 struct nsproxy;
 struct pid;
 struct pid_namespace;
+struct rusage;
 struct task_struct;
 struct user_namespace;
+struct waitid_info;
 
 /**
  * enum nsexec_state - nsexec lifecycle states
@@ -75,6 +77,8 @@ void nsexec_put(struct nsexec *c);
 bool nsexec_is_file(struct file *file);
 void nsexec_copy(struct pid *pid, struct nsexec *nsexec);
 void nsexec_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
+long nsexec_waitid(int upid, struct waitid_info *infop, int options,
+		    struct rusage *ru);
 #else
 static inline void nsexec_put(struct nsexec *c)
 {
@@ -93,6 +97,12 @@ static inline void nsexec_exit(struct pid_namespace *pid_ns,
 				struct task_struct *tsk)
 {
 }
+
+static inline long nsexec_waitid(int upid, struct waitid_info *infop,
+				  int options, struct rusage *ru)
+{
+	return -EINVAL;
+}
 #endif /* CONFIG_NSEXEC */
 
 #endif /* _LINUX_NSEXEC_H */
diff --git a/include/uapi/linux/wait.h b/include/uapi/linux/wait.h
index 85b809fc9f11..0841fb44ed10 100644
--- a/include/uapi/linux/wait.h
+++ b/include/uapi/linux/wait.h
@@ -18,6 +18,7 @@
 #define P_PID		1
 #define P_PGID		2
 #define P_PIDFD		3
+#define P_NSEXEC	4
 
 
 #endif /* _UAPI_LINUX_WAIT_H */
diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804..798aad3d59c2 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -71,6 +71,7 @@
 #include <linux/unwind_deferred.h>
 #include <linux/uaccess.h>
 #include <linux/pidfs.h>
+#include <linux/nsexec.h>
 
 #include <uapi/linux/wait.h>
 
@@ -1803,6 +1804,9 @@ static long kernel_waitid(int which, pid_t upid, struct waitid_info *infop,
 	struct wait_opts wo;
 	long ret;
 
+	if (which == P_NSEXEC)
+		return nsexec_waitid(upid, infop, options, ru);
+
 	ret = kernel_waitid_prepare(&wo, which, upid, infop, options, ru);
 	if (ret)
 		return ret;
diff --git a/kernel/nsexec.c b/kernel/nsexec.c
index 8c3726b05d55..1df16f70b456 100644
--- a/kernel/nsexec.c
+++ b/kernel/nsexec.c
@@ -16,6 +16,7 @@
 #include <linux/wait.h>
 #include <uapi/linux/wait.h>
 #include <linux/file.h>
+#include <linux/freezer.h>
 #include <linux/fs.h>
 #include <linux/anon_inodes.h>
 #include <linux/nsexec.h>
@@ -41,6 +42,8 @@
 #include <linux/idr.h>
 #include <uapi/linux/nsexec.h>
 
+#include "exit.h"
+
 void nsexec_put(struct nsexec *c)
 {
 	if (!c || !refcount_dec_and_test(&c->usage))
@@ -214,6 +217,86 @@ static long nsexec_share_nsfd(struct nsexec *c, unsigned long arg)
 	return 0;
 }
 
+/**
+ * DOC: P_NSEXEC
+ *
+ * ``waitid(P_NSEXEC, nsexec_fd, infop, options, NULL)`` waits freezably until
+ * ``nsexec_fd`` reaches ``NSEXEC_DEAD`` (unless ``WNOHANG`` or ``O_NONBLOCK`` is
+ * set) and writes init's exit information into ``infop`` without consuming it.
+ * ``options`` must include ``WEXITED`` and may include ``WNOHANG`` and
+ * ``WNOWAIT``; ``rusage`` must be ``NULL``, and the caller must run in an
+ * ancestor active PID namespace.
+ */
+long nsexec_waitid(int upid, struct waitid_info *infop, int options,
+		    struct rusage *ru)
+{
+	struct pid_namespace *pid_ns;
+	unsigned int f_flags;
+	struct nsexec *nsexec;
+	bool nonblock;
+	int status;
+	kuid_t uid;
+	long ret;
+
+	if (upid < 0 || ru)
+		return -EINVAL;
+	if (options & ~(WEXITED | WNOHANG | WNOWAIT))
+		return -EINVAL;
+	if (!(options & WEXITED))
+		return -EINVAL;
+
+	CLASS(fd, f)(upid);
+	if (fd_empty(f) || !nsexec_is_file(fd_file(f)))
+		return -EBADF;
+
+	f_flags = READ_ONCE(fd_file(f)->f_flags);
+	nonblock = (options & WNOHANG) || (f_flags & O_NONBLOCK);
+	nsexec = fd_file(f)->private_data;
+	pid_ns = task_active_pid_ns(current);
+
+	if (!pidns_is_ancestor(nsexec->ns->pid_ns_for_children, pid_ns))
+		return -ECHILD;
+	for (;;) {
+		enum nsexec_state state;
+
+		scoped_guard(spinlock, &nsexec->lock) {
+			state = nsexec->state;
+			if (state == NSEXEC_INIT)
+				return -ECHILD;
+			if (state == NSEXEC_DEAD) {
+				ret = pid_nr_ns(nsexec->init_pid, pid_ns);
+				if (ret <= 0)
+					return -ECHILD;
+				status = nsexec->exit_code;
+				uid = nsexec->init_uid;
+			}
+		}
+		if (state == NSEXEC_DEAD)
+			break;
+		if (nonblock)
+			return (options & WNOHANG) ? 0 : -EAGAIN;
+
+		ret = wait_event_freezable(nsexec->waitq,
+					   READ_ONCE(nsexec->state) ==
+					   NSEXEC_DEAD ||
+					   READ_ONCE(nsexec->state) ==
+					   NSEXEC_INIT);
+		if (ret)
+			return ret;
+	}
+
+	if ((status & 0x7f) == 0) {
+		infop->cause = CLD_EXITED;
+		infop->status = status >> 8;
+	} else {
+		infop->cause = (status & 0x80) ? CLD_DUMPED : CLD_KILLED;
+		infop->status = status & 0x7f;
+	}
+	infop->pid = ret;
+	infop->uid = from_kuid_munged(current_user_ns(), uid);
+	return ret;
+}
+
 static long nsexec_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct nsexec *nsexec = file->private_data;
-- 
2.47.3

