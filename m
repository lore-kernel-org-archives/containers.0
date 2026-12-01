Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094695;
	b=s6oJfsU+qJswLA1Q62+6/dUI56rP/ixOwGRwWN2OCqMuyJp9yrkXi/p4jBlAe2slLBvN
	 7DkQii0US0PviSNuSmTCFFO86ynZBcPfHSHNYpF81qEJtJBOep9AN6PAHRwOjgsWE9F9s
	 xj/BvxKVgvbNSKqHEo7s3Hex+kV41Mq871hYewd9hvfEkD7WkpysIbNmQvbrA2kGNjiI1
	 47fnRh8AOxx4f5XD5Q6nrxfR7bTg9pst88n1/j26oHTYIm+nkU+FqFAs0Ckk7p0z2hvCA
	 QEDkgXA1qyJYKKN5slH+h11q8fJIrsCpCpyffqX0xve4o2hwMJGLqVOWAZOMqr1Ny3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094695;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2NGj7+1bXO2eVw1tXQSlHBIKQL5CKO1CyLwW3LPplGs=;
	b=sc4CbrN6u8exnZxRfrYaGeEPvMRB07Lcww5FMqfJjmRIcuicDP9PeO4D1bhphjBI39+f
	 iaAd5shvuBuATaAaSi5R6/gUMkDfpu1Mti/ixY1/H4NsUCOFx11K9MQNzNh7KL0LGrVrt
	 5A+VMvnlpcICusJ44al42FezNHMDJOOh8kQVtAakZuu7PBiyOz5eWIWSywq5cHu1o9jwX
	 gkCtFjsqHOD3lknwYBnkIsflmTuxn1uWPsO4dlYLuH0reyW5QUaftzbd7jC9vnJJtfXuk
	 FzGWLuMhKTuWuaUFUlr4WglviHTLooO3y4xkJagpEJbyFspAVehceTvul1/r032St2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gS7c9ksr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5AB98606A329;
	Tue,  1 Dec 2026 03:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gS7c9ksr
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BDCD21F00899;
	Tue,  1 Dec 2026 03:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094694;
	bh=2NGj7+1bXO2eVw1tXQSlHBIKQL5CKO1CyLwW3LPplGs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gS7c9ksrEkPJhvabfDvBDb5gE7808v4Q+l65nvo2K8XlhT9eCvy8UesNryBtEWJMw
	 fVivqNS5daWqAM77NUKOoXF1OeI1Mka59irAIvbHddSOPq8GKWCGVRNVj4iXArEFgh
	 bRCPKrDn4TCKU19DQ9W8PHvYIoelC4lh7NCn8uZ5ncjUQHJiu6xsjQPL9ZgPyRWg2j
	 cXFsKBKi4+7mzS5b7OhqAomhGwX3dfLta3ldWYI0hYalGvpbg9fouvmn6WhJY5dNIN
	 XDN6b5QiBn+v+iG+C7m6AYcbgU6v4SAF+tYp4bpv+KMZDTQCLxdpbR96eKRwDn5tL+
	 BMrff8MNfBUHQ==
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
Subject: [RFC PATCH v9 16/29] nsexec: Add NSEXEC_SHARE_NSFD ioctl
Date: Tue,  1 Dec 2026 05:09:48 +0200
Message-ID: <20261201031002.593830-17-jarkko@kernel.org>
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

nsexec_open() isolates every namespace by default rather than relying
on unshare() deny-listing, which prevents workloads such as
host-networked sandboxes or sidecars sharing a network or IPC namespace
from opting into specific existing namespaces.

Add the build-phase NSEXEC_SHARE_NSFD ioctl to replace the nsexec's
cgroup, IPC, UTS, network, or time namespace with a supplied nsfs file
descriptor in-place under nsexec->lock while the nsexec is still in
NSEXEC_INIT, rejecting calls with -EBUSY once CLONE_INTO_NSEXEC
begins. Require CAP_SYS_ADMIN in the nsexec's user namespace, and
require CAP_SYS_ADMIN in the target namespace's owning user namespace
when the caller is not already a member of that namespace.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/uapi/linux/nsexec.h | 14 ++++++
 kernel/nsexec.c             | 90 +++++++++++++++++++++++++++++++++++++
 2 files changed, 104 insertions(+)

diff --git a/include/uapi/linux/nsexec.h b/include/uapi/linux/nsexec.h
index af8e287c229d..7b2d1280d329 100644
--- a/include/uapi/linux/nsexec.h
+++ b/include/uapi/linux/nsexec.h
@@ -38,4 +38,18 @@ enum nsexec_flags {
  */
 #define NSEXEC_GET_NSFD	_IO(NSEXEC_IOCTL_MAGIC, 0x01)
 
+/**
+ * DOC: NSEXEC_SHARE_NSFD
+ *
+ * ``ioctl(nsexec_fd, NSEXEC_SHARE_NSFD, ns_fd)`` replaces the corresponding
+ * member namespace of ``nsexec_fd`` with ``ns_fd`` (``CLONE_NEWCGROUP``,
+ * ``CLONE_NEWIPC``, ``CLONE_NEWUTS``, ``CLONE_NEWNET``, or ``CLONE_NEWTIME``)
+ * while ``nsexec_fd`` is in ``NSEXEC_INIT``.
+ *
+ * Requires ``CAP_SYS_ADMIN`` in the nsexec's user namespace, plus
+ * ``CAP_SYS_ADMIN`` in ``ns_fd``'s owning user namespace when the caller is
+ * not already a member of ``ns_fd``.
+ */
+#define NSEXEC_SHARE_NSFD	_IO(NSEXEC_IOCTL_MAGIC, 0x02)
+
 #endif /* _UAPI_LINUX_NSEXEC_H */
diff --git a/kernel/nsexec.c b/kernel/nsexec.c
index 383fcc7112d4..8c3726b05d55 100644
--- a/kernel/nsexec.c
+++ b/kernel/nsexec.c
@@ -32,6 +32,8 @@
 #include <linux/nsfs.h>
 #include <linux/pid.h>
 #include <linux/pid_namespace.h>
+#include <linux/proc_fs.h>
+#include <linux/proc_ns.h>
 #include <linux/time_namespace.h>
 #include <linux/user_namespace.h>
 #include <linux/uts_namespace.h>
@@ -126,6 +128,92 @@ static long nsexec_get_nsfd(struct nsexec *nsexec, unsigned long nstype)
 	return open_namespace(ns);
 }
 
+static long nsexec_share_nsfd(struct nsexec *c, unsigned long arg)
+{
+	struct ns_common *old_time_children = NULL;
+	struct ns_common *old_ns = NULL;
+	struct ns_common *ns;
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
+	scoped_guard(spinlock, &c->lock) {
+		if (c->state != NSEXEC_INIT)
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
 static long nsexec_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct nsexec *nsexec = file->private_data;
@@ -133,6 +221,8 @@ static long nsexec_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	switch (cmd) {
 	case NSEXEC_GET_NSFD:
 		return nsexec_get_nsfd(nsexec, arg);
+	case NSEXEC_SHARE_NSFD:
+		return nsexec_share_nsfd(nsexec, arg);
 	default:
 		return -ENOIOCTLCMD;
 	}
-- 
2.47.3

