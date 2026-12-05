Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441272;
	b=JIDTqNlOge0ONzVnRIk7puAJE4sJUA7xQGg7qW+E7WCnZODYOScp3P+TKmGqGaQ8QRJR
	 R9nDg58xiOn3bnwLwhdIFGKkiybgSi8KJornkX/boVpdHpw9VY45DbwZ0cI6aTMP+3lK7
	 tpJ0kLSjWBcefyC1R9A5TCZPDNvUKzewQkiqq6AZ8kx4XTX9Ys3Y5ITyThCxdOA6cAJWR
	 KJVgDKXbqqnnXL2lXXUjsoMhQhcjT8kQ7RdtZwW5eWr5r9D965GdNwXfKjPK+TTv3R/05
	 kCMbSfHmhAAAPtOAHfya7Xd539u8lvoEBi7IZcOOyLFrU6rrmh9Nv8ouAczJ9i3Rg3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441272;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=y8SxWSPOC3025KYrcCX3FB0fg5ukIedgV99ayXtgInY=;
	b=g81fjHLcgCiLntAKH9VeKbmtcKt1wXn8B0GLl7F00yI3uhbja7MWNUWlqEOZiHK/Vw2N
	 dhbLeC6nIfpD2nHubeeeyGFdJNIZYFdxhB92aLIW4HHTvOB0EQMdwZMbA8bYO5LrrcQau
	 Fy7im8H/0dLka6x42vAr8TcNVnAyHapL9Df4Q7wQay5JPsHkgmAPY/9DRtwijRpEPqkTf
	 vTVBB6U9hDn/1xi+ehnV56YCmmpmh/ETlALJGUyKY5f+ldnRReyFPa98c5iuGOzvAjaP/
	 Fbaa5ihA7ufhQ+d+GPxnU4AgK3K1W9yrdO9yGt66ZnQnSOG54z4keJClfVgsRnQLSkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaclmzN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 49534606A335;
	Sat,  5 Dec 2026 03:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaclmzN2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2AA0D1F00A12;
	Sat,  5 Dec 2026 03:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441271;
	bh=y8SxWSPOC3025KYrcCX3FB0fg5ukIedgV99ayXtgInY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CaclmzN2NvHy7UvLIfxAhcDfZRdr0Lo2FtwGq304y6kBgcXWstzqCa5tTaVr0AQzu
	 3vBPOL8hT80kfYkDNg5atERPoirZHTwfmzpZbTe9s7ohiynTj49H84gogOPVmK5L1B
	 m7hdghY8USoFNb2vIMfeMhsMUvXx4e/ySMrENCULc846dc3EsGB4lxQ4OU1RWMatab
	 QCG35v+TLzw5hYER6naprTaXm8jUBfbTg8SJuw+08odbOMAHpeMKLgQ4kkFBoMGEWg
	 0fagmfoqJNGFztAr4QFi0Vpw1PbBOyJgOxiivh02NaoqTyT0qkmryCgXe/9Mgy5Xkm
	 7ygl6IbVmL2eA==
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
Subject: [RFC PATCH v10 16/28] exit: Support P_RUNFD in waitid()
Date: Sat,  5 Dec 2026 05:26:21 +0200
Message-ID: <20261205032633.1702772-17-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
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
status, so an external manager holding a run file descriptor cannot
wait on a run init process forked by another process or observe
exit status multiple times across observers.

Add P_RUNFD to waitid() and wire kernel_waitid() to runfd_waitid()
to wait freezably and interruptibly on a run file descriptor until
the run reaches RUNFD_DEAD and populate siginfo_t with init's
caller-visible TGID, munged UID, and exit status without consuming it.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/runfd.h     | 10 +++++
 include/uapi/linux/wait.h |  1 +
 kernel/exit.c             |  4 ++
 kernel/runfd.c            | 83 +++++++++++++++++++++++++++++++++++++++
 4 files changed, 98 insertions(+)

diff --git a/include/linux/runfd.h b/include/linux/runfd.h
index 8f18afee7d5b..eb2e8db5844f 100644
--- a/include/linux/runfd.h
+++ b/include/linux/runfd.h
@@ -19,8 +19,10 @@ struct file;
 struct nsproxy;
 struct pid;
 struct pid_namespace;
+struct rusage;
 struct task_struct;
 struct user_namespace;
+struct waitid_info;
 
 /**
  * enum runfd_state - run lifecycle states
@@ -75,6 +77,8 @@ void runfd_put(struct run *c);
 bool runfd_is_file(struct file *file);
 void runfd_copy(struct pid *pid, struct run *run);
 void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
+long runfd_waitid(int upid, struct waitid_info *infop, int options,
+		  struct rusage *ru);
 #else
 static inline void runfd_put(struct run *c)
 {
@@ -93,6 +97,12 @@ static inline void runfd_exit(struct pid_namespace *pid_ns,
 			      struct task_struct *tsk)
 {
 }
+
+static inline long runfd_waitid(int upid, struct waitid_info *infop,
+				int options, struct rusage *ru)
+{
+	return -EINVAL;
+}
 #endif /* CONFIG_RUNFD */
 
 #endif /* _LINUX_RUNFD_H */
diff --git a/include/uapi/linux/wait.h b/include/uapi/linux/wait.h
index 85b809fc9f11..fc36f4e12d6e 100644
--- a/include/uapi/linux/wait.h
+++ b/include/uapi/linux/wait.h
@@ -18,6 +18,7 @@
 #define P_PID		1
 #define P_PGID		2
 #define P_PIDFD		3
+#define P_RUNFD	4
 
 
 #endif /* _UAPI_LINUX_WAIT_H */
diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804..e8ec67d307b4 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -71,6 +71,7 @@
 #include <linux/unwind_deferred.h>
 #include <linux/uaccess.h>
 #include <linux/pidfs.h>
+#include <linux/runfd.h>
 
 #include <uapi/linux/wait.h>
 
@@ -1803,6 +1804,9 @@ static long kernel_waitid(int which, pid_t upid, struct waitid_info *infop,
 	struct wait_opts wo;
 	long ret;
 
+	if (which == P_RUNFD)
+		return runfd_waitid(upid, infop, options, ru);
+
 	ret = kernel_waitid_prepare(&wo, which, upid, infop, options, ru);
 	if (ret)
 		return ret;
diff --git a/kernel/runfd.c b/kernel/runfd.c
index 45e5709dbc0e..52a07a108705 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -17,6 +17,7 @@
 #include <linux/wait.h>
 #include <uapi/linux/wait.h>
 #include <linux/file.h>
+#include <linux/freezer.h>
 #include <linux/fs.h>
 #include <linux/anon_inodes.h>
 #include <linux/runfd.h>
@@ -42,6 +43,8 @@
 #include <linux/idr.h>
 #include <uapi/linux/runfd.h>
 
+#include "exit.h"
+
 void runfd_put(struct run *c)
 {
 	if (!c || !refcount_dec_and_test(&c->usage))
@@ -215,6 +218,86 @@ static long runfd_share_nsfd(struct run *c, unsigned long arg)
 	return 0;
 }
 
+/**
+ * DOC: P_RUNFD
+ *
+ * ``waitid(P_RUNFD, run_fd, infop, options, NULL)`` waits freezably until
+ * ``run_fd`` reaches ``RUNFD_DEAD`` (unless ``WNOHANG`` or ``O_NONBLOCK`` is
+ * set) and writes init's exit information into ``infop`` without consuming it.
+ * ``options`` must include ``WEXITED`` and may include ``WNOHANG`` and
+ * ``WNOWAIT``; ``rusage`` must be ``NULL``, and the caller must run in an
+ * ancestor active PID namespace.
+ */
+long runfd_waitid(int upid, struct waitid_info *infop, int options,
+		  struct rusage *ru)
+{
+	struct pid_namespace *pid_ns;
+	unsigned int f_flags;
+	struct run *run;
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
+	if (fd_empty(f) || !runfd_is_file(fd_file(f)))
+		return -EBADF;
+
+	f_flags = READ_ONCE(fd_file(f)->f_flags);
+	nonblock = (options & WNOHANG) || (f_flags & O_NONBLOCK);
+	run = fd_file(f)->private_data;
+	pid_ns = task_active_pid_ns(current);
+
+	if (!pidns_is_ancestor(run->ns->pid_ns_for_children, pid_ns))
+		return -ECHILD;
+	for (;;) {
+		enum runfd_state state;
+
+		scoped_guard(spinlock, &run->lock) {
+			state = run->state;
+			if (state == RUNFD_INIT)
+				return -ECHILD;
+			if (state == RUNFD_DEAD) {
+				ret = pid_nr_ns(run->init_pid, pid_ns);
+				if (ret <= 0)
+					return -ECHILD;
+				status = run->exit_code;
+				uid = run->init_uid;
+			}
+		}
+		if (state == RUNFD_DEAD)
+			break;
+		if (nonblock)
+			return (options & WNOHANG) ? 0 : -EAGAIN;
+
+		ret = wait_event_freezable(run->waitq,
+					   READ_ONCE(run->state) ==
+					   RUNFD_DEAD ||
+					   READ_ONCE(run->state) ==
+					   RUNFD_INIT);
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
 static long runfd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct run *run = file->private_data;
-- 
2.47.3

