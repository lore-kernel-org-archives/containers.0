Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441315;
	b=UASEWS7C/NeLfVytZKqWit1XBHRi4ABEbRT4S9AFaBzWfhK7r5xw1NEQf91vQChYCx21
	 iB9LusTUggv2lx6uKEV9tE7q9ToSnlY3cr5we9ITeaTO06EqqaxeHPWuL59oLcrZfTlUV
	 mSQOAhP4PzEvsP6z29ZroXaY3q8aut+r3d/6z2ZKrSlMRXBE4KSy2JPci1ZdvHt9v1lvH
	 MiRzm24cxGrMsQKpQtwgKJiXPY/mDvjL5CB+bfRaW9knZuOfkQx/eBRGcRqN/1gwuqojL
	 2NINhtf99q9Q7P0UK6JGLqixww7J8wsGy8hwTreRUb7HbqmfiTGa8ddn6jfseplXFqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Sq+AI/3M8qVawkNWvYSiTZIe+Sown3GaU1lyYnn3Jgo=;
	b=aUMI40KAwZ0+n/ZByAnu8w9olXm6Jgp38XAHQxLafVPCzkLuMTwQO6vgvZfG9t4PTxQq
	 eYLxB+QnbLIoS1LadAvUxVS3lWhnIKvaWrUW/VUeBFYaN/YJ4igTbgdXmBnUJXlrqzS9s
	 67lGLonItN+MbwNle9opGQY2PMaSjRJ83UogHTnbPoknu3GrfFywqx3GcWJuSrB90AOhj
	 p0EUCQw/krz+8GWlCDOd6N/1JH7e5YRK1c6+Ikdb/GVptzVvnLUzaW0qlNQVw9OwPRp5s
	 c2nXBjFK+6WrLG2kYnhLf2Q44SpzKS3K7vhNNJnBKclSSD4hHuZkfEEnG8BV82jZ1XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aqd0llBR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 613F7606C2BD;
	Sat,  5 Dec 2026 03:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aqd0llBR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 367551F00A25;
	Sat,  5 Dec 2026 03:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441315;
	bh=Sq+AI/3M8qVawkNWvYSiTZIe+Sown3GaU1lyYnn3Jgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Aqd0llBRYA2yhK7m1rYOebQAsH2FMZocHrgCE11CRCuB0j/f8vImS7PpDZz0Byr5g
	 AXXkXfzcB9ePZWuZYwjhUTAHhMyBm7MucugPsNPpFkyOJ6ri2CMvbpvizyoi8EX65n
	 Jd+3AuLHhxUfd3or7oZf5W+kLzba1yqaNafW7fq3DmY50iFysZvUPeChL9S6Qpf/Xs
	 d2+1P4ojuAioTJMsvPWRNIc6NGqcjIE2hzIwWNL5tbUoiJYM6ShJ5LtWu8QwmsNw0k
	 wSYfaYVX1/Tx2ML35x/dB7b8MkNNsSRYuRB1hl1NnXrTc6Na6B9azyeQZK2zlepIvI
	 UiYqHCemHbECw==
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
Subject: [RFC PATCH v10 27/28] docs: Include runfd kernel-doc in the userspace API manual
Date: Sat,  5 Dec 2026 05:26:32 +0200
Message-ID: <20261205032633.1702772-28-jarkko@kernel.org>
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

Add a page that pulls in existing kernel-doc and link it from the
userspace API index.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/userspace-api/index.rst |  1 +
 Documentation/userspace-api/runfd.rst | 77 +++++++++++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 Documentation/userspace-api/runfd.rst

diff --git a/Documentation/userspace-api/index.rst b/Documentation/userspace-api/index.rst
index a68b1bea57a8..01972f764ffc 100644
--- a/Documentation/userspace-api/index.rst
+++ b/Documentation/userspace-api/index.rst
@@ -17,6 +17,7 @@ System calls
    :maxdepth: 1
 
    unshare
+   runfd
    futex2
    ebpf/index
    ioctl/index
diff --git a/Documentation/userspace-api/runfd.rst b/Documentation/userspace-api/runfd.rst
new file mode 100644
index 000000000000..db6f2631d97a
--- /dev/null
+++ b/Documentation/userspace-api/runfd.rst
@@ -0,0 +1,77 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+===========
+runfd uAPI
+===========
+
+Overview
+========
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: Overview
+
+Lifecycle
+=========
+
+.. kernel-doc:: include/linux/runfd.h
+   :identifiers: runfd_state
+
+Flags
+=====
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :identifiers: runfd_flags
+
+Ioctls
+======
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :doc: RUNFD_GET_NSFD
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :doc: RUNFD_SHARE_NSFD
+
+System calls
+============
+
+.. kernel-doc:: kernel/runfd.c
+   :identifiers: sys_runfd
+
+Process creation
+================
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: CLONE_INTO_RUN
+
+Process waiting
+===============
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: P_RUNFD
+
+Signal delivery
+===============
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: pidfd_send_signal
+
+Filesystem configuration
+========================
+
+.. kernel-doc:: fs/fsopen.c
+   :doc: FSCONFIG_SET_RUN
+
+Mount tree installation
+=======================
+
+.. kernel-doc:: fs/namespace.c
+   :doc: MOVE_MOUNT_T_MNTNS
+
+User namespace ID mapping
+=========================
+
+.. kernel-doc:: include/uapi/linux/nsfs.h
+   :identifiers: userns_idmap_extent userns_flags userns_idmap
+
+.. kernel-doc:: kernel/user_namespace.c
+   :identifiers: userns_set_idmap
-- 
2.47.3

