Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094704;
	b=DNgpedcPR+GrTQtNHtZAkMzFWqJMEVCATjIWBcyoxlLQsEs5+ae3rE1fdI4uR0yxw39+
	 Wg0Y84braBh8S+PJentBl3VrseqWiMpeLlHnmvb8AyPxmcnNSyr0XnZZwfYxDIC5nxOxr
	 9wvGxm2efNkPIr1N1QyX8k7tfq6+qU2OWjLSxa8WxxD8SvNphSiPeXll6kMzS0PowZyrO
	 2QNTogm1nCvIBfyF57vP5U0WBcLXgcJFh8uhPb5tjqWkV75dPb0yPhdwvF5OAH8qX6/YY
	 3CpYsiDDTzbysRyc1myDWPaJcjMBp2603upipRgPpPgH2VnssxGf2zy7Eu8nG4mnvYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UGc3BH9f0cYtD19NY3UL10ARHL4wMnFIlPYkhavKkRo=;
	b=nAuBs7RuFJqYYtkriNUhFvE1agAAXZaacBVQo5PRY8dLC/iY8SXHpX7JqTQR9MhoVrrB
	 rHZ+8/gTw88EPKqgDbZxVw0JORg82NpEbNQkUiKEvEraBmcXNpaGGfdDf/giSRRTl1i6s
	 tLOBwh+hbjRt8x7uWLgih23EgidSFKzAPBjoIYkGs8heabYPT87dmFta0fhH9VdEp8Xl2
	 X8B97UQTHis34+J5lZybYWq6V194A4n9Q2A8/1OkLMMJawzIC35JMnzv+et7jm+jEyDjZ
	 ais7P4EsL1MFRCaZqa+2rAPzEan+juJj25D3SC7rlRxVYB1OiuKgdjgxrVyxO+/LbzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brDc6tkz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0CA7D606A327;
	Tue,  1 Dec 2026 03:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brDc6tkz
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 341571F00A18;
	Tue,  1 Dec 2026 03:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094703;
	bh=UGc3BH9f0cYtD19NY3UL10ARHL4wMnFIlPYkhavKkRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=brDc6tkzmFsmRbKB2baKnDJClYNgguZ/qemdORCiVObcQU55x7CDo102C89VgEc5i
	 cqzaHvlxnFri+2YBZ1ZrXEOt4j7Q9+8EQW/kcL5TbZ9MA+AHWWz/w7yvCxtbg/UTDA
	 bJTZOEVgeoc5TkwNO6oLlSDsw9cRCQPqaKK1BIge2APdxzgMDMt7sYwZHbGt8B4hG4
	 NXDkJ8/7LiStEEMsqOf7AO1Jk6DH2hnH0Co9mTgJOgLh14/T3UmpFIa0KlGlU8eD5N
	 87qLOO3ybf+Osg++5mgBogqtiWRuNInstjXNNmizUGyxB9OSNlM0J8xnGn5RIAW5Dx
	 hSDImfunS/zeg==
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
Subject: [RFC PATCH v9 18/29] signal: Support nsexec fds in pidfd_send_signal()
Date: Tue,  1 Dec 2026 05:09:50 +0200
Message-ID: <20261201031002.593830-19-jarkko@kernel.org>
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

Signaling every process inside an nsexec from userspace via /proc is
racy against concurrent fork() calls.

Teach pidfd_send_signal() to dispatch nsexec file descriptors to
nsexec_send_signal() when info is NULL and flags is 0. Require an
ancestor active PID namespace, walk the nsexec's PID namespace IDR
under tasklist_lock, and deliver a validated signal once to each thread
group including in-flight forks by member processes, aggregating
per-process delivery results.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/nsexec.h | 10 +++++++
 kernel/nsexec.c        | 59 ++++++++++++++++++++++++++++++++++++++++++
 kernel/signal.c        |  4 +++
 3 files changed, 73 insertions(+)

diff --git a/include/linux/nsexec.h b/include/linux/nsexec.h
index e6d772482d1f..6eee61c30f3c 100644
--- a/include/linux/nsexec.h
+++ b/include/linux/nsexec.h
@@ -20,6 +20,7 @@ struct nsproxy;
 struct pid;
 struct pid_namespace;
 struct rusage;
+struct siginfo;
 struct task_struct;
 struct user_namespace;
 struct waitid_info;
@@ -79,6 +80,8 @@ void nsexec_copy(struct pid *pid, struct nsexec *nsexec);
 void nsexec_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
 long nsexec_waitid(int upid, struct waitid_info *infop, int options,
 		    struct rusage *ru);
+int nsexec_send_signal(struct file *file, int sig,
+			struct siginfo __user *info, unsigned int flags);
 #else
 static inline void nsexec_put(struct nsexec *c)
 {
@@ -103,6 +106,13 @@ static inline long nsexec_waitid(int upid, struct waitid_info *infop,
 {
 	return -EINVAL;
 }
+
+static inline int nsexec_send_signal(struct file *file, int sig,
+				      struct siginfo __user *info,
+				      unsigned int flags)
+{
+	return -EBADF;
+}
 #endif /* CONFIG_NSEXEC */
 
 #endif /* _LINUX_NSEXEC_H */
diff --git a/kernel/nsexec.c b/kernel/nsexec.c
index 1df16f70b456..895cc8c3429d 100644
--- a/kernel/nsexec.c
+++ b/kernel/nsexec.c
@@ -297,6 +297,65 @@ long nsexec_waitid(int upid, struct waitid_info *infop, int options,
 	return ret;
 }
 
+/**
+ * DOC: pidfd_send_signal
+ *
+ * ``pidfd_send_signal(nsexec_fd, sig, NULL, 0)`` delivers ``sig`` (or ``0`` for
+ * a permission and existence probe) once to each member thread group in a
+ * running nsexec. ``info`` must be ``NULL``, ``flags`` must be ``0``, and the
+ * caller must run in an ancestor active PID namespace.
+ */
+int nsexec_send_signal(struct file *file, int sig,
+			struct siginfo __user *info, unsigned int flags)
+{
+	struct nsexec *nsexec = file->private_data;
+	struct pid_namespace *pid_ns = nsexec->ns->pid_ns_for_children;
+	bool any_success = false;
+	bool any_other = false;
+	bool any_perm = false;
+	int other_err = 0;
+	struct pid *pid;
+	int nr;
+
+	if (info || flags || sig < 0 || !valid_signal(sig))
+		return -EINVAL;
+	if (!pidns_is_ancestor(pid_ns, task_active_pid_ns(current)))
+		return -EXDEV;
+	if (READ_ONCE(nsexec->state) != NSEXEC_RUNNING)
+		return -ESRCH;
+
+	scoped_guard(rcu) {
+		read_lock(&tasklist_lock);
+		idr_for_each_entry(&pid_ns->idr, pid, nr) {
+			struct task_struct *task = pid_task(pid, PIDTYPE_TGID);
+			int err;
+
+			if (!task)
+				continue;
+
+			err = group_send_sig_info(sig, SEND_SIG_NOINFO, task,
+						  PIDTYPE_MAX);
+			if (!err) {
+				any_success = true;
+			} else if (err == -EPERM) {
+				any_perm = true;
+			} else if (err != -ESRCH && !any_other) {
+				any_other = true;
+				other_err = err;
+			}
+		}
+		read_unlock(&tasklist_lock);
+	}
+
+	if (any_success)
+		return 0;
+	if (any_other)
+		return other_err;
+	if (any_perm)
+		return -EPERM;
+	return -ESRCH;
+}
+
 static long nsexec_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct nsexec *nsexec = file->private_data;
diff --git a/kernel/signal.c b/kernel/signal.c
index dd770e68faee..217e99c6ac63 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -37,6 +37,7 @@
 #include <linux/capability.h>
 #include <linux/freezer.h>
 #include <linux/pid_namespace.h>
+#include <linux/nsexec.h>
 #include <linux/nsproxy.h>
 #include <linux/user_namespace.h>
 #include <linux/uprobes.h>
@@ -4181,6 +4182,9 @@ SYSCALL_DEFINE4(pidfd_send_signal, int, pidfd, int, sig,
 		if (fd_empty(f))
 			return -EBADF;
 
+		if (nsexec_is_file(fd_file(f)))
+			return nsexec_send_signal(fd_file(f), sig, info, flags);
+
 		/* Is this a pidfd? */
 		pid = pidfd_to_pid(fd_file(f));
 		if (IS_ERR(pid))
-- 
2.47.3

