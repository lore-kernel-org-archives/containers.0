Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799699;
	b=2EOb02o5pTkSsXHoM5rg2jimK/bYrcBVycCYDSAqhRrBjsSiKqbWyhORTAq+i9HWd2Bx
	 /nSwmviyGJqN4UofZzrT4paD6vJq7GwzpdaRzXQuWvuKtGAEUDbFOTecHcghMGlYbwSWz
	 Yhtzc8rGA2QmQ+7oQXmyqp7UvB7EVg4Y/mP7fz1W9JtkaVGliw51gimZLsrCx4+4xYcDm
	 t5rW7kMDgfC0Enf5PbfqYcfLO/HGoq46YObPc2xyrpRfHOgvfv3V9Br+Hjm45lPI2grBU
	 Yujfto/eKd9IAYZGlGnYEvybFGx72u8DogjVQSEJLn6+Pac25mgzidQxjoLx43NIkhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799699;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cdWfpy2tGaYuQJSuyqZrq1FShAA4Bb4QNUUD/HGDKMQ=;
	b=eNUteZk413VtwgDXYr+49ePiCz5rULTXRvUKPViKT+t8xxBrCj3wfw8S/d6BCml1A7mI
	 8E/0fz7RXklV3sKAvTsW7sG5k9JA7srhMdEwHgMJCOsLZy3B/DedT2li1S/xslU3USZH6
	 8RfSPXoB7SmBkkeIhQAnLrB30MC9W4bPNWQPguBBP0i7CzofTZIbhQhWfwdfetWncbJ/4
	 ZG6LlyGqUv5/quJ3XR/P15jkVt75GnIWi3MuwdYiK/DIJSAQ+huAEHQdR+VP99W0kAWxk
	 CpTZLLhbhSLh4eQKw0BTqba7iQ339niaQr0CYg2rOkgIpXCkbZL4XrHK1ABWPYmemXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlUAlUex;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3E0F5606A31D;
	Wed,  9 Dec 2026 07:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlUAlUex
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 55B071F0092B;
	Wed,  9 Dec 2026 07:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799699;
	bh=cdWfpy2tGaYuQJSuyqZrq1FShAA4Bb4QNUUD/HGDKMQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AlUAlUexzV3OnTUescLvM6W++tHB+pPp8SyymijXwoau+1jllCWO4UGIMEn15M1/7
	 p37mBEZc5ZjJlTs4//dcj90MBPj3n/PpcfNDxcSzo0xIiiKSUNYakI0sKBWBZFF0b1
	 hodG+rzRj0cLa9GVZhvmokD4wmD+UPIUUD9+B6FqPcEcP+VhmvNddxkQT+ZqaUiYXu
	 JGPYqM+zVyE1MqqS7c3YytJ9mWoluVzP+BcyZTIkdwN4utudhzbgbGOyreUGWGHD/p
	 UDVMPpOeY2aQZxgL19fGXRWPZ7/jaIVGUEvi1IM4riL9OzbxgIg7hbBuu27WzLKqid
	 sISsieEOxKcFQ==
Date: Wed, 9 Dec 2026 09:01:34 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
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
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v12 14/30] runfd: Add core infrastructure
Message-ID: <axj8zmW30QV7K2DE@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-15-jarkko@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208144501.1176622-15-jarkko@kernel.org>

On Tue, Dec 08, 2026 at 04:44:44PM +0200, Jarkko Sakkinen wrote:
> Linux namespaces can be created and entered individually, but userspace
> orchestrators lack a single control object that binds a full detached
> namespace set and an init process lifecycle behind a pollable file
> descriptor. Because this object manages process lifecycle, wait and
> signal delivery, VFS mount delegation, and LSM state rather than
> representing an nsfs namespace entity, model it as a distinct run
> abstraction.
> 
> Add struct run, its lifecycle states, reference counting, uAPI
> flags, and anonymous inode file operations under CONFIG_RUNFD. Drop
> active and passive namespace references on final release, send SIGKILL
> to the run init thread group on final file release when
> RUNFD_AUTOKILL is set, and report POLLHUP from poll() once the run reaches
> RUNFD_DEAD.
> 
> Make the existing clone3() architecture opt-out visible to Kconfig.
> Do not offer RUNFD on architectures that cannot start its init.
> 
> Co-developed-by: David Howells <dhowells@redhat.com>
> Signed-off-by: David Howells <dhowells@redhat.com>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

This needs +1 state:

diff --git a/kernel/runfd.c b/kernel/runfd.c
index f2e0670d87ca..33aa1b599570 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -63,20 +63,23 @@
  *			``RUNFD_GET_NSFD(CLONE_NEWPID)`` and
  *			``pidfd_send_signal()`` are enabled, and
  *			``RUNFD_SHARE_NSFD`` returns ``-EBUSY``.
+ * @RUNFD_EXITING:	PID 1 is tearing down its PID namespace. New joins,
+ *			PID namespace lookups and run-wide signals are rejected.
  * @RUNFD_DEAD:	Terminal phase entered after PID 1 exits and the PID
  *			namespace has killed and reaped all member processes.
  *			``poll()`` reports ``POLLHUP`` and
  *			``RUNFD_GET_EXIT_STATUS`` reports PID 1's exit status.
  *
- * State transitions advance from %RUNFD_NEW through %RUNFD_STARTING and
- * %RUNFD_RUNNING to %RUNFD_DEAD, reverting from %RUNFD_STARTING to
- * %RUNFD_NEW only if the initial bootstrap fork fails.
+ * State transitions advance from %RUNFD_NEW through %RUNFD_STARTING,
+ * %RUNFD_RUNNING and %RUNFD_EXITING to %RUNFD_DEAD. Only a failed
+ * bootstrap fork reverts %RUNFD_STARTING to %RUNFD_NEW.
  */
 enum runfd_state {
 	RUNFD_NEW	= 0,
 	RUNFD_STARTING	= 1,
 	RUNFD_RUNNING	= 2,
-	RUNFD_DEAD	= 3,
+	RUNFD_EXITING	= 3,
+	RUNFD_DEAD	= 4,
 };

This exposes also a majorcoverage gap in kselftest. It should have
multiple artificial run happening concurrently, and probably with
randomized start times.

Br, Jarkko
